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


-- sqlcl_snapshot {"hash":"179a6a44f986f988ba47f0db7648a0b4c5fc7aaf","type":"TRIGGER","name":"TRG_SDB_X_GOM_REGREQ_AUDIT","schemaName":"HALODB","sxml":""}