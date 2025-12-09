-- liquibase formatted sql
-- changeset HALO:1764243461086 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_field_display_filter.sql
-- sqlcl_snapshot src/database/halo/functions/gom_field_display_filter.sql:null:d2c24c5872715fc0d96e04f7007251b0e88feb42:create

create or replace function halo.gom_field_display_filter (
    p_itemname  in varchar2,
    p_privacy   in number default 0, -- 1 = user is allowed to see privacy
    p_master_id in number default null, -- Allow check for specific workflow only - if the master_id is provided, the current master workflow is used
    p_wf_id     in number default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Checks whether to show a field or not based on the DATAELEMENTS code list
-- Input/Output:       Returns 0 to show, 1 to hide
-- Changes:            1.0, 2022-05-01 HLP-1081:  HALO 4.01
--                     2.0, 2023-02-16 PSP  HLP-3858: updated to use new dedicateed code list (1003)
--                          Please refer to JIRA for scripts to migrate existing settings in the old code list
--                     3.0, 2024-06-07 JD HLP-8962: add country logic and additional query
------------------------------------------------  

    l_result       number;
    l_wf_id        number;
    l_territory_id number;
    l_query        varchar2(4000 char);
    l_use_query    varchar2(10);
    l_val          varchar2(4000);
begin
    if p_master_id is not null then
        begin
            select
                nvl(gm.master_wf_id, p_wf_id),
                (
                    select
                        gxt_territory_id
                    from
                        gom_process_master_x_territory
                    where
                            gxt_master_id = gm.master_id
                        and gxt_revision = gm.revision
                        and is_primary = 1
                )
            into
                l_wf_id,
                l_territory_id
            from
                gom_process_master gm
            where
                    gm.master_id = p_master_id
                and gm.current_revision = 1;

        exception
            when others then
                l_wf_id := null;
                l_territory_id := null;
        end;
    end if;

    begin
        select
            lv_numval2,
            lv_charval6,
            lv_charval7
        into
            l_result,
            l_use_query,
            l_query
        from
            (
                select
                    lv_numval2,
                    lv_charval6,
                    lv_charval7
                from
                    gom_lv
                where
                        lv_refid = 1003
                    and lv_charval1 = p_itemname
                    and ( lv_numval3 = nvl(l_wf_id, p_wf_id)
                          or lv_numval3 is null )
                    and ( lv_numval2 = 3
                          and lv_charval5 = l_territory_id
                          or lv_numval2 <> 3 )
                order by
                    lv_numval3 desc nulls last,
                    lv_numval2 desc
            )
        where
            rownum = 1; /* sort to show workflow specific matches first, then local */
    exception
        when no_data_found then
            l_result := 0;
    end;

    if l_use_query = 1 then
        begin
            execute immediate l_query
            into l_val
                using p_master_id;
        exception
            when no_data_found then
                return 1; -- hide if query does not return a value (else continue)
            when others then
                gom_write_log('ERROR: GOM_FIELD_DISPLAY_FILTER: '
                              || p_itemname
                              || ' '
                              || sqlerrm
                              || ', query: ' || l_query);
        end;
    end if;

    if l_result = 1 then
        return 1; -- hide
    elsif
        ( l_result = 2
        or l_result = 3 )
        and p_privacy = 0
    then
        return 1; -- hide due to P_PRIVACY
    else
        return 0;
    end if;

end gom_field_display_filter;
/

