-- liquibase formatted sql
-- changeset HALODB:1764329861402 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_device_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_device_audit.sql:null:304f06ec5685cbc2288514d462af1dae2a3e4923:create

create or replace editionable trigger halodb.trg_mpd_device_audit after
    insert or update or delete on halodb.mpd_device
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
            if nvl(:old.trademark_name,
                   '-1') <> nvl(:new.trademark_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TRADEMARK_NAME',
                    p_page_id          => 252,
                    p_value            => :new.trademark_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.trademark_name,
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

            if nvl(:old.mah_org_id,
                   '-1') <> nvl(:new.mah_org_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MAH_ORG_ID',
                    p_page_id          => 252,
                    p_value            => :new.mah_org_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mah_org_id,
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

            if nvl(:old.device_identifier,
                   '-1') <> nvl(:new.device_identifier,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_IDENTIFIER',
                    p_page_id          => 252,
                    p_value            => :new.device_identifier,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.device_identifier,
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

            if nvl(:old.model_num,
                   '-1') <> nvl(:new.model_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MODEL_NUM',
                    p_page_id          => 252,
                    p_value            => :new.model_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.model_num,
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

            if nvl(:old.quantity_per_pkg,
                   '-1') <> nvl(:new.quantity_per_pkg,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'QUANTITY_PER_PKG',
                    p_page_id          => 252,
                    p_value            => :new.quantity_per_pkg,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.quantity_per_pkg,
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

            if nvl(:old.listing_num,
                   '-1') <> nvl(:new.listing_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LISTING_NUM',
                    p_page_id          => 252,
                    p_value            => :new.listing_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.listing_num,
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

            if nvl(:old.sterility_indicator_flag,
                   '-1') <> nvl(:new.sterility_indicator_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'STERILITY_INDICATOR_FLAG',
                    p_page_id          => 252,
                    p_value            => :new.sterility_indicator_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sterility_indicator_flag,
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

            if nvl(:old.sterilisation_req_flag,
                   '-1') <> nvl(:new.sterilisation_req_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'STERILISATION_REQ_FLAG',
                    p_page_id          => 252,
                    p_value            => :new.sterilisation_req_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sterilisation_req_flag,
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

            if nvl(:old.implantable_flag,
                   '-1') <> nvl(:new.implantable_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANTABLE_FLAG',
                    p_page_id          => 252,
                    p_value            => :new.implantable_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.implantable_flag,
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

            if nvl(:old.dev_usage_count,
                   '-1') <> nvl(:new.dev_usage_count,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_USAGE_COUNT',
                    p_page_id          => 252,
                    p_value            => :new.dev_usage_count,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_usage_count,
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

            if nvl(:old.availability,
                   '-1') <> nvl(:new.availability,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AVAILABILITY',
                    p_page_id          => 252,
                    p_value            => :new.availability,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.availability,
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

            if nvl(:old.mpd_device_id,
                   '-1') <> nvl(:new.mpd_device_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_DEVICE_ID',
                    p_page_id          => 252,
                    p_value            => :new.mpd_device_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_device_id,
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

            if nvl(:old.sender_local_code,
                   '-1') <> nvl(:new.sender_local_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 252,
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

            if nvl(:old.mpd_st_source_id,
                   '-1') <> nvl(:new.mpd_st_source_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_SOURCE_ID',
                    p_page_id          => 252,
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

        elsif deleting then
            record_version := halo.gom_current_record_version(:old.master_id) + 1;
            if :old.trademark_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'TRADEMARK_NAME',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trademark_name,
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

            if :old.mah_org_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MAH_ORG_ID',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mah_org_id,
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

            if :old.device_identifier is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_IDENTIFIER',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.device_identifier,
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

            if :old.model_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'MODEL_NUM',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.model_num,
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

            if :old.quantity_per_pkg is not null then
                halo.get_audit_values(
                    p_source_name      => 'QUANTITY_PER_PKG',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.quantity_per_pkg,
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

            if :old.listing_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'LISTING_NUM',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.listing_num,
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

            if :old.sterility_indicator_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'STERILITY_INDICATOR_FLAG',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sterility_indicator_flag,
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

            if :old.sterilisation_req_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'STERILISATION_REQ_FLAG',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sterilisation_req_flag,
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

            if :old.implantable_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMPLANTABLE_FLAG',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.implantable_flag,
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

            if :old.dev_usage_count is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_USAGE_COUNT',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_usage_count,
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

            if :old.availability is not null then
                halo.get_audit_values(
                    p_source_name      => 'AVAILABILITY',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.availability,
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

            if :old.mpd_device_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_DEVICE_ID',
                    p_page_id          => 252,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_device_id,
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

            if :old.sender_local_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 252,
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

            if :old.mpd_st_source_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_SOURCE_ID',
                    p_page_id          => 252,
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

        end if;

    end if;
end;
/

alter trigger halodb.trg_mpd_device_audit enable;

