-- liquibase formatted sql
-- changeset HALODB:1764329815972 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rms_x_risk_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rms_x_risk_audit.sql:null:8046f1ef78c26cae7e32128e0f72561ef2c11196:create

create or replace editionable trigger halodb.trg_gom_rms_x_risk_audit after
    insert or update or delete on halodb.gom_rms_x_risk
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
        master_id = :old.rxr_riskid;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then
        record_version := halo.gom_current_record_version(:new.rxr_rmsid);
        if nvl(:old.rxr_rmsid,
               '-1') <> :new.rxr_rmsid then
            begin
                select distinct
                    master_title
                into l_temp
                from
                    gom_process_master
                where
                        master_wf_id = 281
                    and current_revision = 1
                    and nvl(master_deactivated, 0) = 0
                    and master_id = :new.rxr_riskid;

            exception
                when others then
                    null;
            end;

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'RMS - Risk',
                l_temp || ' [LOOKUP]',
                :new.rxr_rmsid,
                record_version
            );

        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(:old.rxr_rmsid);
        begin
            select distinct
                master_title
            into l_temp
            from
                gom_process_master
            where
                    master_wf_id = 281
                and current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_id = :old.rxr_riskid;

        exception
            when others then
                null;
        end;

        halo.gom_audit_char_add(
            v('APP_USER'),
            current_timestamp,
            'RMS - Risk',
            l_temp || ' [LOOKUP] [DELETED]',
            :old.rxr_rmsid,
            record_version
        );

    end if;

end;
/

alter trigger halodb.trg_gom_rms_x_risk_audit enable;

