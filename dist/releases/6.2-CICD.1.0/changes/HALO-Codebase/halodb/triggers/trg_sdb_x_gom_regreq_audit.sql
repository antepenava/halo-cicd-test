-- liquibase formatted sql
-- changeset HALODB:1764329880611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_sdb_x_gom_regreq_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_sdb_x_gom_regreq_audit.sql:null:00685dbccba99b1fb1ee28cb2ce67027a7548d01:create

create or replace editionable trigger halodb.trg_sdb_x_gom_regreq_audit after
    insert or update or delete on halodb.sdb_x_gom_regreq
    for each row
declare
    record_version   number;
    linked_record    varchar(255);
    l_revision_only  number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
begin
    select
        count(1)
    into l_revision_only
    from
        halo_audit_rev_only
    where
        master_id = :old.regreq_id;

    if (
        inserting
        and ( l_revision_only = 0 )
    )
    or updating then
        record_version := halo.gom_current_record_version(:new.regreq_id);
        if nvl(:old.argus_reg_rep_name,
               '-1') <> :new.argus_reg_rep_name then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Reg. Rep - Linked SDB Rule',
                :new.argus_reg_rep_name
                || ' [LOOKUP][INTERFACE]',
                :new.regreq_id,
                record_version
            );

        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(:old.regreq_id);
        halo.gom_audit_char_add(
            v('APP_USER'),
            current_timestamp,
            'Reg. Rep - Linked SDB Rule',
            :old.argus_reg_rep_name
            || ' [LOOKUP][INTERFACE][DELETED]',
            :old.regreq_id,
            record_version
        );

    end if;

end;
/

alter trigger halodb.trg_sdb_x_gom_regreq_audit enable;

