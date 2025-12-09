-- liquibase formatted sql
-- changeset HALODB:1764329812504 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_ter_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_ter_audit.sql:null:7d70b4457f2368f634749cdf315487d4e9c3ada1:create

create or replace editionable trigger halodb.trg_gom_process_master_x_ter_audit after
    insert or update or delete on halodb.gom_process_master_x_territory
    for each row
declare
    l_record_version number;
    l_territory      varchar2(500);
    l_revision_only  number;
    new_hash         number;
    old_hash         number;
begin
    select
        count(1)
    into l_revision_only
    from
        halo_audit_rev_only
    where
        master_id = :old.gxt_master_id;

    if (
        inserting
        and l_revision_only = 0
    ) then
        l_record_version := halo.gom_current_record_version(:new.gxt_master_id) + 1;
        begin
            select
                territory
            into l_territory
            from
                halo.view_territories
            where
                territory_id = :new.gxt_territory_id;

        exception
            when no_data_found then
                l_territory := null;
        end;

        halo.gom_audit_char_add(
            p_user_id           => v('APP_USER'),
            p_audit_timestamp   => current_timestamp,
            p_field_label       => 'Master Territory',
            p_field_value       => l_territory,
            p_process_record_id => :new.gxt_master_id,
            p_record_version    => l_record_version,
            p_audit_value_old   => '[Added]'
        );

        halo.gom_audit_char_add(
            p_user_id           => v('APP_USER'),
            p_audit_timestamp   => current_timestamp,
            p_field_label       => 'Master Territory - Primary ['
                             || l_territory
                             || ']',
            p_field_value       => :new.is_primary,
            p_process_record_id => :new.gxt_master_id,
            p_record_version    => l_record_version,
            p_audit_value_old   => '[Added]'
        );

    elsif updating then
        l_record_version := halo.gom_current_record_version(:new.gxt_master_id) + 1;
        begin
            select
                territory
            into l_territory
            from
                halo.view_territories
            where
                territory_id = :new.gxt_territory_id;

        exception
            when no_data_found then
                l_territory := null;
        end;

        select
            ora_hash(nvl(:old.gxt_master_id,
                         '-1')) + ora_hash(nvl(:old.gxt_territory_id,
                                               '-1')) + ora_hash(nvl(:old.is_primary,
                                                                     '-1'))
        into old_hash
        from
            dual;

        select
            ora_hash(nvl(:new.gxt_master_id,
                         '-1')) + ora_hash(nvl(:new.gxt_territory_id,
                                               '-1')) + ora_hash(nvl(:new.is_primary,
                                                                     '-1'))
        into new_hash
        from
            dual;

        if old_hash <> new_hash then
            halo.gom_audit_char_add(
                p_user_id           => v('APP_USER'),
                p_audit_timestamp   => current_timestamp,
                p_field_label       => 'Master Territory - Primary ['
                                 || l_territory
                                 || ']',
                p_field_value       => :new.is_primary,
                p_process_record_id => :new.gxt_master_id,
                p_record_version    => l_record_version,
                p_audit_value_old   => :old.is_primary
            );
        end if;

    elsif deleting then
        l_record_version := halo.gom_current_record_version(:old.gxt_master_id) + 1;
        begin
            select
                territory
            into l_territory
            from
                halo.view_territories
            where
                territory_id = :old.gxt_territory_id;

        exception
            when no_data_found then
                l_territory := null;
        end;

        halo.gom_audit_char_add(
            p_user_id           => v('APP_USER'),
            p_audit_timestamp   => current_timestamp,
            p_field_label       => 'Master Territory',
            p_field_value       => '[Deleted]',
            p_process_record_id => :old.gxt_master_id,
            p_record_version    => l_record_version,
            p_audit_value_old   => l_territory
        );

    end if;

end;
/

alter trigger halodb.trg_gom_process_master_x_ter_audit enable;

