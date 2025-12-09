-- liquibase formatted sql
-- changeset HALODB:1764329737497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_agreement_x_org_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_agreement_x_org_audit.sql:null:6310e87ba8003ae9d2b5da6899726378153deba6:create

create or replace editionable trigger halodb.trg_gom_agreement_x_org_audit after
    insert or update or delete on halodb.gom_agreement_x_org
    for each row
declare
    record_version  number;
    linked_org      halo.gom_process_master.master_title%type := '';
    l_revision_only number;
begin
    select
        count(1)
    into l_revision_only
    from
        halo.halo_audit_rev_only
    where
        master_id = :old.agreement_master_id;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then
        record_version := halo.gom_current_record_version(:new.agreement_master_id) + 1;
        select
            master_title
        into linked_org
        from
            halo.gom_process_master
        where
                current_revision = 1
            and master_id = :new.orgentity_id;

        if nvl(:old.agreement_master_id,
               '-1') <> :new.agreement_master_id then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Related organization ' || linked_org,
                '[Added]',
                :new.agreement_master_id,
                record_version,
                null
            );
        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(:old.agreement_master_id) + 1;
        select
            master_title
        into linked_org
        from
            halo.gom_process_master
        where
                current_revision = 1
            and master_id = :old.orgentity_id;

        record_version := halo.gom_current_record_version(:old.agreement_master_id);
        halo.gom_audit_char_add(
            v('APP_USER'),
            current_timestamp,
            'Related organization ' || linked_org,
            '[Deleted]',
            :old.agreement_master_id,
            record_version,
            null
        );

    end if;

exception
    when no_data_found then
        null; -- ignore if obsolete destinations are linked
end;
/

alter trigger halodb.trg_gom_agreement_x_org_audit enable;

