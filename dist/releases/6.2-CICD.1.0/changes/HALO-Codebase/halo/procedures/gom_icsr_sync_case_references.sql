-- liquibase formatted sql
-- changeset HALO:1764324936578 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_icsr_sync_case_references.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_icsr_sync_case_references.sql:null:68a762850b870bb839ca8bcb54543c3b5862e14a:create

create or replace procedure halo.gom_icsr_sync_case_references (
    p_parent_master_id         in number,
    p_fu_master_id             in number,
    p_restore_prev_master_refs in number default 0,
    p_workflow_id              in number default null,
    p_mergemode                number default 0,
    p_userorgassource          number default 0
) -- defaults used of not configured in the code list
 is 
------------------------------------------------ 
-- Purpose:            Updates the references  (c.1.9.1.r / c.1.10.1.r) of two icsrs that are linked. Used on page 126, 140 and in the automated duplicate search. Configurable via code lists
-- Input/Output:       p_restore_prev_master_refs: if 1, then the references of the master previous version are merged into the current version (required i.e. after merging or overwriting with FU data)
--                     p_workflow_id: Workflow ID to use for aquiring configurations - defaults to the id of the incoming (p_fu_master_id) record if not provided
--                     p_MergeMode: Set to 1, to check against the sync. on merge switch (lv_charval4) from the code list
--                     p_userOrgAsSource: Add the organization (c.3.2) of the sender to the identifier source after the configured source 
-- Changes:            21-jan-2024, psp, created HLP-8021


------------------------------------------------  

    l_master_revision                 number := gom_current_prec_revision(p_parent_master_id);
    l_fu_revision                     number := gom_current_prec_revision(p_fu_master_id);
    l_linktype                        varchar2(255 char);
    l_sourcetype                      varchar2(255 char);
    l_syncc11onmerge                  number;
    l_syncc181onmerge                 number;
    l_syncon                          number;
    l_skipchildupdates                number;
    l_wf_id                           number;
    l_addorgtosource                  number;
    l_defaultsourcetype               varchar2(255 char) := 'Sender organization ID (Sender Organizational name not available)';
    l_skip_fu_merge_source_identifier varchar2(10) := nvl(
        gom_field_default_value(
            p_itemname  => 'FU_MERGE_SOURCE_IDENTIFIER',
            p_master_id => p_fu_master_id
        ),
        'false'
    );
begin 
    -- Restore logic (used post-merging)
    gom_write_log('INFO: GOM_ICSR_SYNC_CASE_REFERENCES initiated with p_parent_master_id: '
                  || to_char(p_parent_master_id)
                  || ', p_fu_master_id: '
                  || to_char(p_fu_master_id)
                  || ', p_restore_prev_master_refs: '
                  || to_char(p_restore_prev_master_refs)
                  || ', p_workflow_id: ' || to_char(p_workflow_id));

    if
        p_restore_prev_master_refs = 1
        and l_master_revision is not null
        and l_fu_revision is not null
    then
        insert into gom_e2br3_c_1_9_1_r (
            master_id,
            revision,
            c_1_9_1_r_1,
            c_1_9_1_r_2
        )
            select
                p_parent_master_id,
                l_master_revision,
                c_1_9_1_r_1,
                c_1_9_1_r_2
            from
                (
                    select
                        m.c_1_9_1_r_1,
                        m.c_1_9_1_r_2
                    from
                        gom_e2br3_c_1_9_1_r m
                    where
                            m.master_id = p_parent_master_id
                        and m.revision = l_master_revision - 1
                        and upper(m.c_1_9_1_r_2) not in (
                            select
                                upper(m.c_1_9_1_r_2)
                            from
                                gom_e2br3_c_1_9_1_r m
                            where
                                    m.master_id = p_parent_master_id
                                and m.revision = l_master_revision
                        )
                );

        insert into gom_e2br3_c_1_10_r (
            master_id,
            revision,
            c_1_10_r
        )
            select
                p_parent_master_id,
                l_master_revision,
                c_1_10_r
            from
                (
                    select
                        m.c_1_10_r
                    from
                        gom_e2br3_c_1_10_r m
                    where
                            m.master_id = p_parent_master_id
                        and m.revision = l_master_revision - 1
                        and upper(m.c_1_10_r) not in (
                            select
                                c_1_10_r
                            from
                                gom_e2br3_c_1_10_r m
                            where
                                    m.master_id = p_parent_master_id
                                and m.revision = l_master_revision
                        )
                );

    end if; -- End restore from previous version

    ------------------------------------------    
    -- Link synchronization logic
    ------------------------------------------    
    if
        l_master_revision is not null
        and l_fu_revision is not null
    then 

            -- Check the type of ICSR link to create (i.e, source identifier OR Linked case)
        begin
            select
                l.lv_charval2,
                l.lv_charval3, -- Free text source link text
                nvl(lv_numval4, 0),
                nvl(lv_numval3, 0),
                nvl(lv_charval4, 0),
                nvl(lv_charval5, 0),
                nvl(lv_charval6, p_userorgassource)
            into
                l_linktype,
                l_sourcetype,
                l_syncon,
                l_skipchildupdates,
                l_syncc11onmerge,
                l_syncc181onmerge,
                l_addorgtosource
            from
                     gom_process_master_linked_records x
                join gom_lv l on l.lv_numval1 = x.link_type_id
                                 and lv_refid = 111 /* Record link types */
            where
                    x.master_id = p_parent_master_id
                and x.revision = l_master_revision
                and linked_master_id = p_fu_master_id;

        exception
            when others then
                l_linktype := null;
                l_sourcetype := null;
                gom_write_log('GOM_ICSR_SYNC_CASE_REFERENCES: No link configuration found (master_id '
                              || p_fu_master_id
                              || '). ' || sqlerrm);
        end;

        if
            p_mergemode = 1
            and ( l_syncc11onmerge = 1
            or l_syncc181onmerge = 1 )
        or (
            p_mergemode = 0
            and l_syncon = 1
        ) then
            if l_addorgtosource = 1 then
                begin
                    select
                        l_sourcetype
                        || (
                            case
                                when l_sourcetype is not null then
                                    ' / '
                                else
                                    null
                            end
                        )
                        || substr(
                            nvl(c_3_2, l_defaultsourcetype),
                            1,
                            255
                        )
                    into l_sourcetype
                    from
                        gom_e2br3_c
                    where
                            master_id = p_fu_master_id
                        and revision = l_fu_revision;

                exception
                    when others then
                        l_sourcetype := l_defaultsourcetype;
                end;
            end if;

                -- Add child refs. to parent
            if upper(l_linktype) = 'LINKED CASE' then
                begin
                    if l_syncc11onmerge = 1 then
                        insert into gom_e2br3_c_1_10_r (
                            master_id,
                            revision,
                            c_1_10_r
                        )
                            select
                                p_parent_master_id,
                                l_master_revision,
                                c_1_1
                            from
                                gom_e2br3_c r
                            where
                                    r.master_id = p_fu_master_id
                                and r.revision = l_fu_revision
                                and upper(r.c_1_1) not in (
                                    select
                                        upper(m.c_1_10_r)
                                    from
                                        gom_e2br3_c_1_10_r m -- Exclude if already added
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                )
                                and upper(r.c_1_1) != (
                                    select
                                        upper(c_1_1)
                                    from
                                        gom_e2br3_c m -- Exclude if matching c.1.1
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                )
                                and upper(r.c_1_1) != (
                                    select
                                        upper(c_1_8_1)
                                    from
                                        gom_e2br3_c m -- Exclude if matching c.1.8.1
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                );

                    end if;

                    if l_syncc181onmerge = 1 then
                        insert into gom_e2br3_c_1_10_r (
                            master_id,
                            revision,
                            c_1_10_r
                        )
                            select
                                p_parent_master_id,
                                l_master_revision,
                                c_1_8_1
                            from
                                gom_e2br3_c r
                            where
                                    r.master_id = p_fu_master_id
                                and r.revision = l_fu_revision
                                and upper(r.c_1_8_1) not in (
                                    select
                                        upper(m.c_1_10_r)
                                    from
                                        gom_e2br3_c_1_10_r m -- Exclude if already added
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                )
                                and upper(r.c_1_8_1) != (
                                    select
                                        upper(c_1_1)
                                    from
                                        gom_e2br3_c m -- Exclude if matching c.1.1
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                )
                                and upper(r.c_1_8_1) != (
                                    select
                                        upper(c_1_8_1)
                                    from
                                        gom_e2br3_c m -- Exclude if matching c.1.8.1
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                );

                    end if;

                end;

            elsif upper(l_linktype) = 'SOURCE IDENTIFIER' then
                begin
                        -- c.1.1
                    if
                        l_syncc11onmerge = 1
                        and l_skip_fu_merge_source_identifier = 'false'
                    then
                        insert into gom_e2br3_c_1_9_1_r (
                            master_id,
                            revision,
                            c_1_9_1_r_1,
                            c_1_9_1_r_2
                        )
                            select
                                p_parent_master_id,
                                l_master_revision,
                                l_sourcetype,
                                c_1_1
                            from
                                gom_e2br3_c r
                            where
                                    r.master_id = p_fu_master_id
                                and r.revision = l_fu_revision
                                and upper(r.c_1_1) not in (
                                    select
                                        upper(m.c_1_9_1_r_2)
                                    from
                                        gom_e2br3_c_1_9_1_r m -- Exclude if already added
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                )
                                and upper(r.c_1_1) != (
                                    select
                                        upper(c_1_1)
                                    from
                                        gom_e2br3_c m -- Exclude if matching c.1.1
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                )
                                and upper(r.c_1_1) != (
                                    select
                                        upper(c_1_8_1)
                                    from
                                        gom_e2br3_c m -- Exclude if matching c.1.8.1
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                );

                    end if;

                        -- c.1.8.1
                    if l_syncc181onmerge = 1 then
                        insert into gom_e2br3_c_1_9_1_r (
                            master_id,
                            revision,
                            c_1_9_1_r_1,
                            c_1_9_1_r_2
                        )
                            select
                                p_parent_master_id,
                                l_master_revision,
                                l_sourcetype,
                                c_1_8_1
                            from
                                gom_e2br3_c r
                            where
                                    r.master_id = p_fu_master_id
                                and r.revision = l_fu_revision
                                and upper(r.c_1_8_1) not in (
                                    select
                                        upper(m.c_1_9_1_r_2)
                                    from
                                        gom_e2br3_c_1_9_1_r m -- Exclude if already added
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                )
                                and upper(r.c_1_8_1) != (
                                    select
                                        upper(c_1_1)
                                    from
                                        gom_e2br3_c m -- Exclude if matching c.1.1
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                )
                                and upper(r.c_1_8_1) != (
                                    select
                                        upper(c_1_8_1)
                                    from
                                        gom_e2br3_c m -- Exclude if matching c.1.8.1
                                    where
                                            m.master_id = p_parent_master_id
                                        and m.revision = l_master_revision
                                );

                    end if;

                end;
            end if;

                -- Add parent refs to child
            if l_skipchildupdates = 0 then
                if upper(l_linktype) = 'LINKED CASE' then
                    begin
                        -- c.1.1
                        if l_syncc11onmerge = 1 then
                            insert into gom_e2br3_c_1_10_r (
                                master_id,
                                revision,
                                c_1_10_r
                            )
                                select
                                    p_fu_master_id,
                                    l_fu_revision,
                                    c_1_1
                                from
                                    gom_e2br3_c r
                                where
                                        r.master_id = p_parent_master_id
                                    and r.revision = l_master_revision
                                    and upper(r.c_1_1) not in (
                                        select
                                            upper(m.c_1_10_r)
                                        from
                                            gom_e2br3_c_1_10_r m -- Exclude if already added
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    )
                                    and upper(r.c_1_1) != (
                                        select
                                            upper(c_1_1)
                                        from
                                            gom_e2br3_c m -- Exclude if matching c.1.1
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    )
                                    and upper(r.c_1_1) != (
                                        select
                                            upper(c_1_8_1)
                                        from
                                            gom_e2br3_c m -- Exclude if matching c.1.8.1
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    );

                        end if;

                        -- c.1.8.1     
                        if l_syncc181onmerge = 1 then
                            insert into gom_e2br3_c_1_10_r (
                                master_id,
                                revision,
                                c_1_10_r
                            )
                                select
                                    p_fu_master_id,
                                    l_fu_revision,
                                    c_1_8_1
                                from
                                    gom_e2br3_c r
                                where
                                        r.master_id = p_parent_master_id
                                    and r.revision = l_master_revision
                                    and upper(r.c_1_8_1) not in (
                                        select
                                            upper(m.c_1_10_r)
                                        from
                                            gom_e2br3_c_1_10_r m -- Exclude if already added
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    )
                                    and upper(r.c_1_8_1) != (
                                        select
                                            upper(c_1_1)
                                        from
                                            gom_e2br3_c m -- Exclude if matching c.1.1
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    )
                                    and upper(r.c_1_8_1) != (
                                        select
                                            upper(c_1_8_1)
                                        from
                                            gom_e2br3_c m -- Exclude if matching c.1.8.1
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    );

                        end if;

                    end;

                elsif upper(l_linktype) = 'SOURCE IDENTIFIER' then
                    begin
                        -- C.1.1
                        if l_syncc11onmerge = 1 then
                            insert into gom_e2br3_c_1_9_1_r (
                                master_id,
                                revision,
                                c_1_9_1_r_1,
                                c_1_9_1_r_2
                            )
                                select
                                    p_fu_master_id,
                                    l_fu_revision,
                                    l_sourcetype,
                                    c_1_1
                                from
                                    gom_e2br3_c r
                                where
                                        r.master_id = p_parent_master_id
                                    and r.revision = l_master_revision
                                    and upper(r.c_1_1) not in (
                                        select
                                            upper(m.c_1_9_1_r_2)
                                        from
                                            gom_e2br3_c_1_9_1_r m -- Exclude if already added
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    )
                                    and upper(r.c_1_1) != (
                                        select
                                            upper(c_1_1)
                                        from
                                            gom_e2br3_c m -- Exclude if matching c.1.1
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    )
                                    and upper(r.c_1_1) != (
                                        select
                                            upper(c_1_8_1)
                                        from
                                            gom_e2br3_c m -- Exclude if matching c.1.8.1
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    );

                        end if;

                        if l_syncc181onmerge = 1 then
                            insert into gom_e2br3_c_1_9_1_r (
                                master_id,
                                revision,
                                c_1_9_1_r_1,
                                c_1_9_1_r_2
                            )
                                select
                                    p_fu_master_id,
                                    l_fu_revision,
                                    l_sourcetype,
                                    c_1_8_1
                                from
                                    gom_e2br3_c r
                                where
                                        r.master_id = p_parent_master_id
                                    and r.revision = l_master_revision
                                    and upper(r.c_1_8_1) not in (
                                        select
                                            upper(m.c_1_9_1_r_2)
                                        from
                                            gom_e2br3_c_1_9_1_r m -- Exclude if already added
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    )
                                    and upper(r.c_1_8_1) != (
                                        select
                                            upper(c_1_1)
                                        from
                                            gom_e2br3_c m -- Exclude if matching c.1.1
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    )
                                    and upper(r.c_1_8_1) != (
                                        select
                                            upper(c_1_8_1)
                                        from
                                            gom_e2br3_c m -- Exclude if matching c.1.8.1
                                        where
                                                m.master_id = p_fu_master_id
                                            and m.revision = l_fu_revision
                                    );

                        end if;

                    end;
                end if;
            end if; -- End skip child updates
        end if; -- Sync on
    end if;

exception
    when others then
        raise;
end;
/

