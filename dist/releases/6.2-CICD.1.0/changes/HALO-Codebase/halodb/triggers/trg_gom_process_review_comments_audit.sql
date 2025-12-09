-- liquibase formatted sql
-- changeset HALODB:1764329813208 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_review_comments_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_review_comments_audit.sql:null:e7d5225c2d8c9d530a0f1c52908f16786c8b63f0:create

create or replace editionable trigger halodb.trg_gom_process_review_comments_audit after
    insert or update or delete on halodb.gom_process_review_comments
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then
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
            if nvl(:old.chapter,
                   '-1') <> nvl(:new.chapter,
                                '-1') then
                halo.get_audit_values(
                    p_item_name        => 'P156_CHAPTER',
                    p_page_id          => 156,
                    p_value            => :new.chapter,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.chapter,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :new.id
                    || ']',
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.no_change_required,
                   '-1') <> nvl(:new.no_change_required,
                                '-1') then
                halo.get_audit_values(
                    p_item_name        => 'P156_NO_CHANGE_REQUIRED',
                    p_page_id          => 156,
                    p_value            => :new.no_change_required,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.no_change_required,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :new.id
                    || ']',
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.reason,
                   '-1') <> nvl(:new.reason,
                                '-1') then
                halo.get_audit_values(
                    p_item_name        => 'P156_REASON',
                    p_page_id          => 156,
                    p_value            => :new.reason,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reason,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :new.id
                    || ']',
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.old,
                   '-1') <> nvl(:new.old,
                                '-1') then
                halo.get_audit_values(
                    p_item_name        => 'P156_OLD',
                    p_page_id          => 156,
                    p_value            => :new.old,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.old,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :new.id
                    || ']',
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.new,
                   '-1') <> nvl(:new.new,
                                '-1') then
                halo.get_audit_values(
                    p_item_name        => 'P156_NEW',
                    p_page_id          => 156,
                    p_value            => :new.new,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.new,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :new.id
                    || ']',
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
                    p_item_name        => 'P156_COMMENTS',
                    p_page_id          => 156,
                    p_value            => :new.comments,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.comments,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :new.id
                    || ']',
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.responsible,
                   '-1') <> nvl(:new.responsible,
                                '-1') then
                halo.get_audit_values(
                    p_item_name        => 'P156_RESPONSIBLE',
                    p_page_id          => 156,
                    p_value            => :new.responsible,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.responsible,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :new.id
                    || ']',
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            if :old.chapter is not null then
                halo.get_audit_values(
                    p_source_name      => 'P156_CHAPTER',
                    p_page_id          => 156,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.chapter,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :old.id
                    || ']',
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.no_change_required is not null then
                halo.get_audit_values(
                    p_source_name      => 'P156_NO_CHANGE_REQUIRED',
                    p_page_id          => 156,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.no_change_required,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :old.id
                    || ']',
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.reason is not null then
                halo.get_audit_values(
                    p_source_name      => 'P156_REASON',
                    p_page_id          => 156,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reason,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :old.id
                    || ']',
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.old is not null then
                halo.get_audit_values(
                    p_source_name      => 'P156_OLD',
                    p_page_id          => 156,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.old,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :old.id
                    || ']',
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.new is not null then
                halo.get_audit_values(
                    p_source_name      => 'P156_NEW',
                    p_page_id          => 156,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.new,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :old.id
                    || ']',
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.comments is not null then
                halo.get_audit_values(
                    p_source_name      => 'P156_COMMENTS',
                    p_page_id          => 156,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.comments,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :old.id
                    || ']',
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.responsible is not null then
                halo.get_audit_values(
                    p_source_name      => 'P156_RESPONSIBLE',
                    p_page_id          => 156,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.responsible,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' ['
                    || :old.id
                    || ']',
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        end if;

    end if;

    null;
end;
/

alter trigger halodb.trg_gom_process_review_comments_audit enable;

