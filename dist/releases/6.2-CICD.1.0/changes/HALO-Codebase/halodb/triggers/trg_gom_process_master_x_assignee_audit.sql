-- liquibase formatted sql
-- changeset HALODB:1764329811530 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_assignee_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_assignee_audit.sql:null:392cfc1ca7a52e43fdc9318d720e716535a45093:create

create or replace editionable trigger halodb.trg_gom_process_master_x_assignee_audit after
    insert or update or delete on halodb.gom_process_master_x_assignee
    for each row
declare
    record_version  number;
    new_type        varchar2(100);
    old_type        varchar2(100);
    new_hash        number;
    old_hash        number;
    l_revision_only number;
begin
    if v('APP_USER') is not null then -- bypass audit if the update is not made by an end user (i.e. updated via interface) 

        select
            count(1)
        into l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = :old.gxa_master_id;

        if updating then
            record_version := halo.gom_current_record_version(:new.gxa_master_id) + 1;
            select
                nvl(lv_charval1, '-')
            into new_type
            from
                gom_lv
            where
                    lv_refid = 115
                and lv_numval1 = :new.assignment_type_id;

            select
                nvl(lv_charval1, '-')
            into old_type
            from
                gom_lv
            where
                    lv_refid = 115
                and lv_numval1 = :old.assignment_type_id;

            select
                ora_hash(nvl(:old.gxa_master_id,
                             '-1')) + ora_hash(nvl(:old.gxa_master_user_id,
                                                   '-1')) + ora_hash(nvl(:old.assignment_type_id,
                                                                         '-1'))
            into old_hash
            from
                dual;

            select
                ora_hash(nvl(:new.gxa_master_id,
                             '-1')) + ora_hash(nvl(:new.gxa_master_user_id,
                                                   '-1')) + ora_hash(nvl(:new.assignment_type_id,
                                                                         '-1'))
            into new_hash
            from
                dual;

            if old_hash <> new_hash then
                halo.gom_audit_char_add(
                    p_user_id           => v('APP_USER'),
                    p_audit_timestamp   => current_timestamp,
                    p_field_label       => 'User Assignment Type ['
                                     || :new.gxa_master_user_id
                                     || ']',
                    p_field_value       => new_type,
                    p_process_record_id => :new.gxa_master_id,
                    p_record_version    => record_version,
                    p_audit_value_old   => old_type
                );
            end if;

        elsif
            inserting
            and ( l_revision_only = 0 )
        then
            record_version := halo.gom_current_record_version(:new.gxa_master_id) + 1;
            select
                nvl(lv_charval1, '-')
            into new_type
            from
                gom_lv
            where
                    lv_refid = 115
                and lv_numval1 = :new.assignment_type_id;

            halo.gom_audit_char_add(
                p_user_id           => v('APP_USER'),
                p_audit_timestamp   => current_timestamp,
                p_field_label       => 'User Assignment',
                p_field_value       => :new.gxa_master_user_id,
                p_process_record_id => :new.gxa_master_id,
                p_record_version    => record_version,
                p_audit_value_old   => '[Added]'
            );

            halo.gom_audit_char_add(
                p_user_id           => v('APP_USER'),
                p_audit_timestamp   => current_timestamp,
                p_field_label       => 'User Assignment Type ['
                                 || :new.gxa_master_user_id
                                 || ']',
                p_field_value       => new_type,
                p_process_record_id => :new.gxa_master_id,
                p_record_version    => record_version,
                p_audit_value_old   => '[Added]'
            );

        elsif deleting then
            record_version := halo.gom_current_record_version(:old.gxa_master_id) + 1;
            select
                nvl(lv_charval1, '')
            into old_type
            from
                gom_lv
            where
                    lv_refid = 115
                and lv_numval1 = :old.assignment_type_id;

            halo.gom_audit_char_add(
                p_user_id           => v('APP_USER'),
                p_audit_timestamp   => current_timestamp,
                p_field_label       => 'User Assignment',
                p_field_value       => '[Deleted]',
                p_process_record_id => :old.gxa_master_id,
                p_record_version    => record_version,
                p_audit_value_old   => :old.gxa_master_user_id
            );

            halo.gom_audit_char_add(
                p_user_id           => v('APP_USER'),
                p_audit_timestamp   => current_timestamp,
                p_field_label       => 'User Assignment Type ['
                                 || :old.gxa_master_user_id
                                 || ']',
                p_field_value       => '[Deleted]',
                p_process_record_id => :old.gxa_master_id,
                p_record_version    => record_version,
                p_audit_value_old   => old_type
            );

        end if;

    end if;
end;
/

alter trigger halodb.trg_gom_process_master_x_assignee_audit enable;

