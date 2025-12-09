-- liquibase formatted sql
-- changeset HALODB:1764329862607 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_atc_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_atc_audit.sql:null:c3f68f314becc9e5f95baa585a8b6e77dc187984:create

create or replace editionable trigger halodb.trg_mpd_mp_atc_audit after
    insert or update or delete on halodb.mpd_mp_atc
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
    if v('APP_USER') is not null then
        select
            master_id,
            revision
        into
            v_master_id,
            v_revision
        from
            mpd_mp mp
        where
                mp.mpd_mp_id = nvl(:new.mpd_mp_id,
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
            if nvl(:old.mpd_st_atc_id,
                   '-1') <> nvl(:new.mpd_st_atc_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_ATC_ID',
                    p_page_id          => 200,
                    p_value            => :new.mpd_st_atc_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 1,
                    p_value_old        => :old.mpd_st_atc_id,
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

            if nvl(:old.atc_code,
                   '-1') <> nvl(:new.atc_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ATC_CODE',
                    p_page_id          => 200,
                    p_value            => :new.atc_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 1,
                    p_value_old        => :old.atc_code,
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
            if :old.mpd_st_atc_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_ATC_ID',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 1,
                    p_value_old        => :old.mpd_st_atc_id,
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

            if :old.atc_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'ATC_CODE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 1,
                    p_value_old        => :old.atc_code,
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

alter trigger halodb.trg_mpd_mp_atc_audit disable;

