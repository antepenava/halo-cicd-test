-- liquibase formatted sql
-- changeset HALODB:1764329870182 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_audit.sql:null:ed0d99d87103af3d78b8aac4465d4e2205a67961:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_audit after
    insert or update or delete on halodb.mpd_mp_pp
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
            if nvl(:old.mpd_mp_pp_id,
                   '-1') <> nvl(:new.mpd_mp_pp_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_PP_ID',
                    p_page_id          => 215,
                    p_value            => :new.mpd_mp_pp_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_mp_pp_id,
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

            if nvl(:old.mpd_mp_id,
                   '-1') <> nvl(:new.mpd_mp_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_ID',
                    p_page_id          => 215,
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

            if nvl(:old.scientific_name,
                   '-1') <> nvl(:new.scientific_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SCIENTIFIC_NAME',
                    p_page_id          => 215,
                    p_value            => :new.scientific_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.scientific_name,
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

            if nvl(:old.mpd_st_pharm_form_id,
                   '-1') <> nvl(:new.mpd_st_pharm_form_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_PHARM_FORM_ID',
                    p_page_id          => 215,
                    p_value            => :new.mpd_st_pharm_form_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_st_pharm_form_id,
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

            if nvl(:old.unit_of_presentation,
                   '-1') <> nvl(:new.unit_of_presentation,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'UNIT_OF_PRESENTATION',
                    p_page_id          => 215,
                    p_value            => :new.unit_of_presentation,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.unit_of_presentation,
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

            if nvl(:old.halo_code_pharm_form,
                   '-1') <> nvl(:new.halo_code_pharm_form,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HALO_CODE_PHARM_FORM',
                    p_page_id          => 215,
                    p_value            => :new.halo_code_pharm_form,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.halo_code_pharm_form,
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
            if :old.mpd_mp_pp_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_PP_ID',
                    p_page_id          => 215,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_mp_pp_id,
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

            if :old.mpd_mp_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_ID',
                    p_page_id          => 215,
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

            if :old.scientific_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'SCIENTIFIC_NAME',
                    p_page_id          => 215,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.scientific_name,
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

            if :old.mpd_st_pharm_form_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_PHARM_FORM_ID',
                    p_page_id          => 215,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_st_pharm_form_id,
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

            if :old.unit_of_presentation is not null then
                halo.get_audit_values(
                    p_source_name      => 'UNIT_OF_PRESENTATION',
                    p_page_id          => 215,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.unit_of_presentation,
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

            if :old.halo_code_pharm_form is not null then
                halo.get_audit_values(
                    p_source_name      => 'HALO_CODE_PHARM_FORM',
                    p_page_id          => 215,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.halo_code_pharm_form,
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

alter trigger halodb.trg_mpd_mp_pp_audit disable;

