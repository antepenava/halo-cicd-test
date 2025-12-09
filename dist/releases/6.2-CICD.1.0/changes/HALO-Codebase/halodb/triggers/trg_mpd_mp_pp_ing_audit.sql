-- liquibase formatted sql
-- changeset HALODB:1764329871642 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_ing_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_ing_audit.sql:null:57e3cff43d953b3694e762ee5abc3ca4e2e81c5f:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_ing_audit after
    insert or update or delete on halodb.mpd_mp_pp_ing
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    v_master_id      number;
    v_revision       number;
   --v_revision_only number;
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
            mpd_mp_pp pp
            left join mpd_mp    mp on mp.mpd_mp_id = pp.mpd_mp_id
        where
                pp.mpd_mp_pp_id = nvl(:new.mpd_mp_pp_id,
                                      :old.mpd_mp_pp_id)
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
                    p_page_id          => 218,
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

            if nvl(:old.mpd_substance_id,
                   '-1') <> nvl(:new.mpd_substance_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_SUBSTANCE_ID',
                    p_page_id          => 218,
                    p_value            => :new.mpd_substance_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_substance_id,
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

            if nvl(:old.low_amount_numer_value,
                   '-1') <> nvl(:new.low_amount_numer_value,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_NUMER_VALUE',
                    p_page_id          => 218,
                    p_value            => :new.low_amount_numer_value,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.low_amount_numer_value,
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

            if nvl(:old.high_amount_numer_value,
                   '-1') <> nvl(:new.high_amount_numer_value,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_NUMER_VALUE',
                    p_page_id          => 218,
                    p_value            => :new.high_amount_numer_value,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.high_amount_numer_value,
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

            if nvl(:old.ingredient_role_id,
                   '-1') <> nvl(:new.ingredient_role_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INGREDIENT_ROLE_ID',
                    p_page_id          => 218,
                    p_value            => :new.ingredient_role_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.ingredient_role_id,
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

            if nvl(:old.low_amount_numer_prefix_id,
                   '-1') <> nvl(:new.low_amount_numer_prefix_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_NUMER_PREFIX_ID',
                    p_page_id          => 218,
                    p_value            => :new.low_amount_numer_prefix_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.low_amount_numer_prefix_id,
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

            if nvl(:old.high_amount_numer_prefix_id,
                   '-1') <> nvl(:new.high_amount_numer_prefix_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_NUMER_PREFIX_ID',
                    p_page_id          => 218,
                    p_value            => :new.high_amount_numer_prefix_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.high_amount_numer_prefix_id,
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

            if nvl(:old.low_amount_numer_unit_id,
                   '-1') <> nvl(:new.low_amount_numer_unit_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_NUMER_UNIT_ID',
                    p_page_id          => 218,
                    p_value            => :new.low_amount_numer_unit_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.low_amount_numer_unit_id,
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

            if nvl(:old.high_amount_numer_unit_id,
                   '-1') <> nvl(:new.high_amount_numer_unit_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_NUMER_UNIT_ID',
                    p_page_id          => 218,
                    p_value            => :new.high_amount_numer_unit_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.high_amount_numer_unit_id,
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

            if nvl(:old.low_amount_denom_value,
                   '-1') <> nvl(:new.low_amount_denom_value,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_DENOM_VALUE',
                    p_page_id          => 218,
                    p_value            => :new.low_amount_denom_value,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.low_amount_denom_value,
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

            if nvl(:old.high_amount_denom_value,
                   '-1') <> nvl(:new.high_amount_denom_value,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_DENOM_VALUE',
                    p_page_id          => 218,
                    p_value            => :new.high_amount_denom_value,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.high_amount_denom_value,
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

            if nvl(:old.low_amount_denom_prefix_id,
                   '-1') <> nvl(:new.low_amount_denom_prefix_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_DENOM_PREFIX_ID',
                    p_page_id          => 218,
                    p_value            => :new.low_amount_denom_prefix_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.low_amount_denom_prefix_id,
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

            if nvl(:old.high_amount_denom_prefix_id,
                   '-1') <> nvl(:new.high_amount_denom_prefix_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_DENOM_PREFIX_ID',
                    p_page_id          => 218,
                    p_value            => :new.high_amount_denom_prefix_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.high_amount_denom_prefix_id,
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

            if nvl(:old.low_amount_denom_unit_id,
                   '-1') <> nvl(:new.low_amount_denom_unit_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_DENOM_UNIT_ID',
                    p_page_id          => 218,
                    p_value            => :new.low_amount_denom_unit_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.low_amount_denom_unit_id,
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

            if nvl(:old.high_amount_denom_unit_id,
                   '-1') <> nvl(:new.high_amount_denom_unit_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_DENOM_UNIT_ID',
                    p_page_id          => 218,
                    p_value            => :new.high_amount_denom_unit_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.high_amount_denom_unit_id,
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

            if nvl(:old.concentration_type_id,
                   '-1') <> nvl(:new.concentration_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CONCENTRATION_TYPE_ID',
                    p_page_id          => 218,
                    p_value            => :new.concentration_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.concentration_type_id,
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

            if nvl(:old.halo_code_substance,
                   '-1') <> nvl(:new.halo_code_substance,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HALO_CODE_SUBSTANCE',
                    p_page_id          => 218,
                    p_value            => :new.halo_code_substance,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.halo_code_substance,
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
                    p_page_id          => 218,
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

            if nvl(:old.mpd_mp_pp_ing_id,
                   '-1') <> nvl(:new.mpd_mp_pp_ing_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_PP_ING_ID',
                    p_page_id          => 218,
                    p_value            => :new.mpd_mp_pp_ing_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_mp_pp_ing_id,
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
                    p_page_id          => 218,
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

            if :old.mpd_substance_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_SUBSTANCE_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_substance_id,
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

            if :old.low_amount_numer_value is not null then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_NUMER_VALUE',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.low_amount_numer_value,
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

            if :old.high_amount_numer_value is not null then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_NUMER_VALUE',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.high_amount_numer_value,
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

            if :old.ingredient_role_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'INGREDIENT_ROLE_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.ingredient_role_id,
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

            if :old.low_amount_numer_prefix_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_NUMER_PREFIX_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.low_amount_numer_prefix_id,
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

            if :old.high_amount_numer_prefix_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_NUMER_PREFIX_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.high_amount_numer_prefix_id,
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

            if :old.low_amount_numer_unit_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_NUMER_UNIT_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.low_amount_numer_unit_id,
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

            if :old.high_amount_numer_unit_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_NUMER_UNIT_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.high_amount_numer_unit_id,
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

            if :old.low_amount_denom_value is not null then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_DENOM_VALUE',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.low_amount_denom_value,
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

            if :old.high_amount_denom_value is not null then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_DENOM_VALUE',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.high_amount_denom_value,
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

            if :old.low_amount_denom_prefix_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_DENOM_PREFIX_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.low_amount_denom_prefix_id,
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

            if :old.high_amount_denom_prefix_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_DENOM_PREFIX_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.high_amount_denom_prefix_id,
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

            if :old.low_amount_denom_unit_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'LOW_AMOUNT_DENOM_UNIT_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.low_amount_denom_unit_id,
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

            if :old.high_amount_denom_unit_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'HIGH_AMOUNT_DENOM_UNIT_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.high_amount_denom_unit_id,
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

            if :old.concentration_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'CONCENTRATION_TYPE_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.concentration_type_id,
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

            if :old.halo_code_substance is not null then
                halo.get_audit_values(
                    p_source_name      => 'HALO_CODE_SUBSTANCE',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.halo_code_substance,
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
                    p_page_id          => 218,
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

            if :old.mpd_mp_pp_ing_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_PP_ING_ID',
                    p_page_id          => 218,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_mp_pp_ing_id,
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

alter trigger halodb.trg_mpd_mp_pp_ing_audit disable;

