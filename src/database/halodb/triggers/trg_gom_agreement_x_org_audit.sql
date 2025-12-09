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


-- sqlcl_snapshot {"hash":"07b2fbcd9d11a5d5f3ca1c92596382e7683d9383","type":"TRIGGER","name":"TRG_GOM_AGREEMENT_X_ORG_AUDIT","schemaName":"HALODB","sxml":""}