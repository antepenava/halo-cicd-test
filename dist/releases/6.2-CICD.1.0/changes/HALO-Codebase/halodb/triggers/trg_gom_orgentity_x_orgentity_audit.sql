-- liquibase formatted sql
-- changeset HALODB:1764329806775 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentity_x_orgentity_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentity_x_orgentity_audit.sql:null:706fc4dd29e8ced1271daefe492c7b4b7906485a:create

create or replace editionable trigger halodb.trg_gom_orgentity_x_orgentity_audit after
    insert or update or delete on halodb.gom_orgentity_x_orgentity
    for each row
declare
    record_version  number;
    linked_org      gom_process_master.master_title%type := '';
    l_revision_only number;
begin
    select
        count(1)
    into l_revision_only
    from
        halo_audit_rev_only
    where
        master_id = :old.oxo_orgentity_id;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then
        record_version := halo.gom_current_record_version(:new.oxo_orgentity_id);
        select
            master_title
        into linked_org
        from
            gom_process_master
        where
                current_revision = 1
            and master_id = :new.oxo_orgentity_linked_id;

        if nvl(:old.oxo_orgentity_id,
               '-1') <> :new.oxo_orgentity_id then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Related organization ' || linked_org,
                '[Added]',
                :new.oxo_orgentity_id,
                record_version
            );
        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(:old.oxo_orgentity_id) + 1;
        select
            master_title
        into linked_org
        from
            gom_process_master
        where
                current_revision = 1
            and master_id = :old.oxo_orgentity_linked_id;

        record_version := halo.gom_current_record_version(:old.oxo_orgentity_id);
        halo.gom_audit_char_add(
            v('APP_USER'),
            current_timestamp,
            'Related organization ' || linked_org,
            '[Deleted]',
            :old.oxo_orgentity_id,
            record_version
        );

    end if;

exception
    when no_data_found then
        null; -- ignore if obsolete destinations are linked
end;
/

alter trigger halodb.trg_gom_orgentity_x_orgentity_audit disable;

