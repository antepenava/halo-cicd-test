-- liquibase formatted sql
-- changeset HALODB:1764329869543 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_package_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_package_audit.sql:null:b319b0ff1fd920e477f0d7ed0454eeb6d44e8905:create

create or replace editionable trigger halodb.trg_mpd_mp_package_audit after
    insert or update or delete on halodb.mpd_mp_package
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    v_master_id      number;
    v_revision       number;
    v_revision_only  number;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)  
        select
            master_id,
            revision
        into
            v_master_id,
            v_revision
        from
            mpd_mp
        where
                mpd_mp_id = nvl(:new.mpd_mp_id,
                                :old.mpd_mp_id)
            and rownum = 1
        order by
            revision desc;

        select
            count(1)
        into l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = v_master_id;

        if (
            inserting
            and ( l_revision_only = 0 )
        )
        or updating then
            record_version := halo.gom_current_record_version(v_master_id) + 1;
            if nvl(:old.mpd_mp_id,
                   '-1') <> nvl(:new.mpd_mp_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_ID',
                    p_page_id          => 213,
                    p_value            => :new.mpd_mp_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_mp_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mpd_mp_package_id,
                   '-1') <> nvl(:new.mpd_mp_package_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_PACKAGE_ID',
                    p_page_id          => 213,
                    p_value            => :new.mpd_mp_package_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_mp_package_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.package_description,
                   '-1') <> nvl(:new.package_description,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PACKAGE_DESCRIPTION',
                    p_page_id          => 213,
                    p_value            => :new.package_description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.package_description,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.pcid,
                   '-1') <> nvl(:new.pcid,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PCID',
                    p_page_id          => 213,
                    p_value            => :new.pcid,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.pcid,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.baid1,
                   '-1') <> nvl(:new.baid1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BAID1',
                    p_page_id          => 213,
                    p_value            => :new.baid1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.baid1,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.baid2,
                   '-1') <> nvl(:new.baid2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BAID2',
                    p_page_id          => 213,
                    p_value            => :new.baid2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.baid2,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.serial_number,
                   '-1') <> nvl(:new.serial_number,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SERIAL_NUMBER',
                    p_page_id          => 213,
                    p_value            => :new.serial_number,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.serial_number,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.sender_local_code,
                   '-1') <> nvl(:new.sender_local_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 213,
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
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(v_master_id) + 1;
            if :old.mpd_mp_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_ID',
                    p_page_id          => 213,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_mp_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mpd_mp_package_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_PACKAGE_ID',
                    p_page_id          => 213,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_mp_package_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.package_description is not null then
                halo.get_audit_values(
                    p_source_name      => 'PACKAGE_DESCRIPTION',
                    p_page_id          => 213,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.package_description,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.pcid is not null then
                halo.get_audit_values(
                    p_source_name      => 'PCID',
                    p_page_id          => 213,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.pcid,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.baid1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'BAID1',
                    p_page_id          => 213,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.baid1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.baid2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'BAID2',
                    p_page_id          => 213,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.baid2,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.serial_number is not null then
                halo.get_audit_values(
                    p_source_name      => 'SERIAL_NUMBER',
                    p_page_id          => 213,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.serial_number,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.sender_local_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 213,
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
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_mpd_mp_package_audit enable;

