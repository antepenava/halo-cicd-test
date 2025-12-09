-- liquibase formatted sql
-- changeset HALODB:1764329762512 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_x_references_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_x_references_audit.sql:null:5474050d97973ca68df0fd0faccaf11ae0f8526e:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_x_references_audit after
    insert or update or delete on halodb.gom_e2br3_c_x_references
    for each row
declare
    v_record_version   number;
    v_decode_value     varchar2(4000 char);
    v_decode_value_old varchar2(4000 char);
    v_decode_label     apex_application_page_items.label%type;
    v_l_revision_only  number;
   --v_master_id          NUMBER;
   --v_revision           NUMBER;
begin
    halo.halo_db_logger.write_log(
        p_modulename    => 'AUDITING',
        p_username      => v('APP_USER'),
        p_packagename   => null,
        p_procedurename => 'TRG_GOM_E2BR3_C_X_REFERENCES_AUDIT',
        p_loglevel      => halo.halo_db_logger.k_ll_debug,
        p_text          => 'BEGIN'
    );

    if v('APP_USER') is not null then   -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)

      -- Check the REVISION-ONLY flag
        select
            count(1)
        into v_l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = :old.master_id;

        if (
            inserting
            and ( v_l_revision_only = 0 )
        )
        or updating then
            v_record_version := auditing.get_current_revision(p_master_id => :new.master_id) + 1;
            if nvl(:old.ref_type,
                   -1) <> nvl(:new.ref_type,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'REF_TYPE',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.ref_type,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.ref_type,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.ref_value,
                   '-1') <> nvl(:new.ref_value,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'REF_VALUE',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.ref_value,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.ref_value,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.entity_id,
                   -1) <> nvl(:new.entity_id,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'ENTITY_ID',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.entity_id,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.entity_id,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

        elsif deleting then
            v_record_version := auditing.get_current_revision(:old.master_id) + 1;
            if :old.ref_type is not null then
                auditing.get_audit_label(
                    p_source_name      => 'REF_TYPE',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.ref_value is not null then
                auditing.get_audit_label(
                    p_source_name      => 'REF_VALUE',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.entity_id is not null then
                auditing.get_audit_label(
                    p_source_name      => 'ENTITY_ID',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

        end if;

    end if;

exception
    when others then
        halo.halo_db_logger.write_log(
            p_modulename    => 'AUDITING',
            p_username      => v('APP_USER'),
            p_packagename   => null,
            p_procedurename => 'TRG_GOM_E2BR3_C_X_REFERENCES_AUDIT',
            p_loglevel      => halo.halo_db_logger.k_ll_error,
            p_text          => 'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace()
        );

        raise;
end;
/

alter trigger halodb.trg_gom_e2br3_c_x_references_audit enable;

