create or replace editionable trigger halodb.trg_gom_rmd_x_rmm_audit after
    insert or update or delete on halodb.gom_rmd_x_rmm
    for each row
declare
    record_version  number;
    l_revision_only number;
    l_temp          varchar2(4000 char);
begin
    select
        count(1)
    into l_revision_only
    from
        halo_audit_rev_only
    where
        master_id = :old.rxr_rmdid;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then
        record_version := halo.gom_current_record_version(:new.rxr_rmmid);
        if nvl(:old.rxr_rmmid,
               '-1') <> :new.rxr_rmmid then
            begin
                select distinct
                    master_title
                into l_temp
                from
                    gom_process_master
                where
                        master_wf_id = 181
                    and current_revision = 1
                    and nvl(master_deactivated, 0) = 0
                    and master_id = :new.rxr_rmdid;

            exception
                when others then
                    null;
            end;

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'RMM - RM Documents',
                l_temp || ' [LOOKUP]',
                :new.rxr_rmmid,
                record_version
            );

        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(:old.rxr_rmmid);
        begin
            select distinct
                master_title
            into l_temp
            from
                gom_process_master
            where
                    master_wf_id = 181
                and current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_id = :old.rxr_rmdid;

        exception
            when others then
                null;
        end;

        halo.gom_audit_char_add(
            v('APP_USER'),
            current_timestamp,
            'RMM - RM Documents',
            l_temp || ' [LOOKUP] [DELETED]',
            :old.rxr_rmmid,
            record_version
        );

    end if;

end;
/

alter trigger halodb.trg_gom_rmd_x_rmm_audit enable;


-- sqlcl_snapshot {"hash":"c091deafaa2315929bdbfcb422f0cef7e52a32db","type":"TRIGGER","name":"TRG_GOM_RMD_X_RMM_AUDIT","schemaName":"HALODB","sxml":""}