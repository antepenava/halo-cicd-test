create or replace editionable trigger halodb.trg_gom_capa_x_group_audit after
    insert or update or delete on halodb.gom_capa_x_group
    for each row
declare
    record_version  number;
    linked_record   varchar(255);
    l_revision_only number;
begin
    select
        count(1)
    into l_revision_only
    from
        halo_audit_rev_only
    where
        master_id = :old.cxg_capaid;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then
        begin
            select
                usergroup_name
            into linked_record
            from
                gom_usergroups
            where
                usergroup_id = :new.cxg_groupid;

        exception
            when no_data_found then
                linked_record := 'Group name not found in lookup!';
        end;

        if nvl(:old.cxg_capaid,
               '-1') <> :new.cxg_capaid then
            record_version := halo.gom_current_record_version(:new.cxg_capaid);
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'CAPA Group',
                linked_record || ' [LOOKUP]',
                :new.cxg_capaid,
                record_version
            );

        end if;

    elsif deleting then
        begin
            select
                usergroup_name
            into linked_record
            from
                gom_usergroups
            where
                usergroup_id = :old.cxg_groupid;

        exception
            when no_data_found then
                linked_record := 'Group name not found in lookup!';
        end;

        record_version := halo.gom_current_record_version(:old.cxg_capaid);
        halo.gom_audit_char_add(
            v('APP_USER'),
            current_timestamp,
            'CAPA Group',
            linked_record || ' [LOOKUP] [DELETED]',
            :old.cxg_capaid,
            record_version
        );

    end if;

end;
/

alter trigger halodb.trg_gom_capa_x_group_audit enable;


-- sqlcl_snapshot {"hash":"4da062ad88dd6e50ee4093b80071a5af3182e096","type":"TRIGGER","name":"TRG_GOM_CAPA_X_GROUP_AUDIT","schemaName":"HALODB","sxml":""}