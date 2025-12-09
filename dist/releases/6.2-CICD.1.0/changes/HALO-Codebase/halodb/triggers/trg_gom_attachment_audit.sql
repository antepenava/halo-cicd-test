-- liquibase formatted sql
-- changeset HALODB:1764329740224 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_attachment_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_attachment_audit.sql:null:b9f9df033d4193c0fb6014c4f56870b8da3b760a:create

create or replace editionable trigger halodb.trg_gom_attachment_audit after
    insert or update or delete on halodb.gom_attachment
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- bypass audit if the update is not made by an end user (i.e. updated via interface)   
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
            if nvl(:old.object_store_ref_key,
                   '-1') <> nvl(:new.object_store_ref_key,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'OBJECT_STORE_REF_KEY',
                    p_page_id          => 113,
                    p_value            => :new.object_store_ref_key,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.object_store_ref_key,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if nvl(:old.filename,
                   '-1') <> nvl(:new.filename,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FILENAME',
                    p_page_id          => 113,
                    p_value            => :new.filename,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.filename,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if nvl(:old.title,
                   '-1') <> nvl(:new.title,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TITLE',
                    p_page_id          => 113,
                    p_value            => :new.title,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.title,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if nvl(:old.description,
                   '-1') <> nvl(:new.description,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DESCRIPTION',
                    p_page_id          => 113,
                    p_value            => :new.description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.description,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if nvl(:old.author,
                   '-1') <> nvl(:new.author,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AUTHOR',
                    p_page_id          => 113,
                    p_value            => :new.author,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.author,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if nvl(:old.comments,
                   '-1') <> nvl(:new.comments,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COMMENTS',
                    p_page_id          => 113,
                    p_value            => :new.author,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.comments,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if nvl(:old.keywords,
                   '-1') <> nvl(:new.keywords,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'KEYWORDS',
                    p_page_id          => 113,
                    p_value            => :new.author,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.keywords,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if nvl(:old.reference_notes,
                   '-1') <> nvl(:new.reference_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REFERENCE_NOTES',
                    p_page_id          => 113,
                    p_value            => :new.author,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.reference_notes,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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
            if :old.object_store_ref_key is not null then
                halo.get_audit_values(
                    p_source_name      => 'OBJECT_STORE_REF_KEY',
                    p_page_id          => 113,
                    p_value            => :old.object_store_ref_key,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.object_store_ref_key,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if :old.filename is not null then
                halo.get_audit_values(
                    p_source_name      => 'FILENAME',
                    p_page_id          => 113,
                    p_value            => :old.filename,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.filename,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if :old.title is not null then
                halo.get_audit_values(
                    p_source_name      => 'TITLE',
                    p_page_id          => 113,
                    p_value            => :old.title,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.title,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if :old.description is not null then
                halo.get_audit_values(
                    p_source_name      => 'DESCRIPTION',
                    p_page_id          => 113,
                    p_value            => :old.description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.description,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if :old.author is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTHOR',
                    p_page_id          => 113,
                    p_value            => :old.author,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.author,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if :old.comments is not null then
                halo.get_audit_values(
                    p_source_name      => 'COMMENTS',
                    p_page_id          => 113,
                    p_value            => :old.comments,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.comments,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if :old.keywords is not null then
                halo.get_audit_values(
                    p_source_name      => 'KEYWORDS',
                    p_page_id          => 113,
                    p_value            => :old.keywords,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.keywords,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

            if :old.reference_notes is not null then
                halo.get_audit_values(
                    p_source_name      => 'REFERENCE_NOTES',
                    p_page_id          => 113,
                    p_value            => :old.reference_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.reference_notes,
                    p_decode_value_old => decode_value_old,
                    p_interactive_grid => 1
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

alter trigger halodb.trg_gom_attachment_audit enable;

