-- liquibase formatted sql
-- changeset HALODB:1764329868810 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_name_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_name_audit.sql:null:9fb8e948cc999748342639453936305e9ac55673:create

create or replace editionable trigger halodb.trg_mpd_mp_name_audit after
    insert or update or delete on halodb.mpd_mp_name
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
                mpd_mp.mpd_mp_id = nvl(:old.mpd_mp_id,
                                       :new.mpd_mp_id)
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
            if nvl(:old.mpd_st_source_id,
                   '-1') <> nvl(:new.mpd_st_source_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_SOURCE_ID',
                    p_page_id          => 204,
                    p_value            => :new.mpd_st_source_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 1,
                    p_value_old        => :old.mpd_st_source_id,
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

            if nvl(:old.name_variation,
                   '-1') <> nvl(:new.name_variation,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NAME_VARIATION',
                    p_page_id          => 204,
                    p_value            => :new.name_variation,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 1,
                    p_value_old        => :old.name_variation,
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

            if nvl(:old.language_code,
                   '-1') <> nvl(:new.language_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LANGUAGE_CODE',
                    p_page_id          => 204,
                    p_value            => :new.language_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 1,
                    p_value_old        => :old.language_code,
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
                    p_page_id          => 204,
                    p_value            => :new.sender_local_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 1,
                    p_value_old        => :old.sender_local_code,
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
            if :old.mpd_st_source_id is not null then
                halo.get_audit_label(
                    p_source_name      => 'MPD_ST_SOURCE_ID',
                    p_page_id          => 204,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    :old.mpd_st_source_id
                );

            end if;

            if :old.name_variation is not null then
                halo.get_audit_label(
                    p_source_name      => 'NAME_VARIATION',
                    p_page_id          => 204,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    :old.name_variation
                );

            end if;

            if :old.language_code is not null then
                halo.get_audit_label(
                    p_source_name      => 'LANGUAGE_CODE',
                    p_page_id          => 204,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    :old.language_code
                );

            end if;

            if :old.sender_local_code is not null then
                halo.get_audit_label(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 204,
                    p_label            => decode_label,
                    p_interactive_grid => 1
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    :old.sender_local_code
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_mpd_mp_name_audit disable;

