-- liquibase formatted sql
-- changeset HALODB:1764329751621 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_1_6_1_r_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_1_6_1_r_audit.sql:null:3b6d9e0ad78580ce241701679851423b0ce24f3c:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_1_6_1_r_audit after
    insert or update or delete on halodb.gom_e2br3_c_1_6_1_r
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)
        select
            count(1)
        into l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = :old.master_id;

        if (
            inserting
            and ( l_revision_only = 0 )
        )
        or updating then
            record_version := halo.gom_current_record_version(:new.master_id) + 1;
            if nvl(:old.c_1_6_1_r_1,
                   '-1') <> nvl(:new.c_1_6_1_r_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1_R_1',
                    p_page_id          => 600,
                    p_value            => :new.c_1_6_1_r_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_6_1_r_1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_6_1_r_2_file_name,
                   '-1') <> nvl(:new.c_1_6_1_r_2_file_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1_R_2_FILE_NAME',
                    p_page_id          => 600,
                    p_value            => :new.c_1_6_1_r_2_file_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_6_1_r_2_file_name,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_6_1_r_2_media_type,
                   '-1') <> nvl(:new.c_1_6_1_r_2_media_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1_R_2_MEDIA_TYPE',
                    p_page_id          => 600,
                    p_value            => :new.c_1_6_1_r_2_media_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_6_1_r_2_media_type,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.c_1_6_1_r_2_doc_type,
                   '-1') <> nvl(:new.c_1_6_1_r_2_doc_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1_R_2_DOC_TYPE',
                    p_page_id          => 600,
                    p_value            => :new.c_1_6_1_r_2_doc_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_1_6_1_r_2_doc_type,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.seq_num,
                   '-1') <> nvl(:new.seq_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 600,
                    p_value            => :new.seq_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.seq_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(:old.master_id) + 1;
            if :old.c_1_6_1_r_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1_R_1',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_6_1_r_1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_6_1_r_2_file_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1_R_2_FILE_NAME',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_6_1_r_2_file_name,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_6_1_r_2_media_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1_R_2_MEDIA_TYPE',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_6_1_r_2_media_type,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.c_1_6_1_r_2_doc_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_1_6_1_R_2_DOC_TYPE',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_1_6_1_r_2_doc_type,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.seq_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.seq_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_gom_e2br3_c_1_6_1_r_audit enable;

