-- liquibase formatted sql
-- changeset HALODB:1764329865369 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_group_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_group_audit.sql:null:74dd68b3e5eaaddaeacb5cad3ab57ead3f4b2ac7:create

create or replace editionable trigger halodb.trg_mpd_mp_group_audit after
    insert or update or delete on halodb.mpd_mp_group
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
            if nvl(:old.sender_local_code,
                   '-1') <> nvl(:new.sender_local_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 253,
                    p_value            => :new.sender_local_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sender_local_code,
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

            if nvl(:old.halo_code,
                   '-1') <> nvl(:new.halo_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HALO_CODE',
                    p_page_id          => 253,
                    p_value            => :new.halo_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.halo_code,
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

            if nvl(:old.mpd_st_source_id,
                   '-1') <> nvl(:new.mpd_st_source_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_SOURCE_ID',
                    p_page_id          => 253,
                    p_value            => :new.mpd_st_source_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_st_source_id,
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

            if nvl(:old.product_type_id,
                   '-1') <> nvl(:new.product_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_TYPE_ID',
                    p_page_id          => 253,
                    p_value            => :new.product_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_type_id,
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

            if nvl(:old.name_variation_type_id,
                   '-1') <> nvl(:new.name_variation_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NAME_VARIATION_TYPE_ID',
                    p_page_id          => 253,
                    p_value            => :new.name_variation_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.name_variation_type_id,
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

            if nvl(:old.comment_mp_group,
                   '-1') <> nvl(:new.comment_mp_group,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COMMENT_MP_GROUP',
                    p_page_id          => 253,
                    p_value            => :new.comment_mp_group,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.comment_mp_group,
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
            if :old.sender_local_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 253,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sender_local_code,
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

            if :old.halo_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'HALO_CODE',
                    p_page_id          => 253,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.halo_code,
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

            if :old.mpd_st_source_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_SOURCE_ID',
                    p_page_id          => 253,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_st_source_id,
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

            if :old.product_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_TYPE_ID',
                    p_page_id          => 253,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_type_id,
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

            if :old.name_variation_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'NAME_VARIATION_TYPE_ID',
                    p_page_id          => 253,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.name_variation_type_id,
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

            if :old.comment_mp_group is not null then
                halo.get_audit_values(
                    p_source_name      => 'COMMENT_MP_GROUP',
                    p_page_id          => 253,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.comment_mp_group,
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

alter trigger halodb.trg_mpd_mp_group_audit disable;

