-- liquibase formatted sql
-- changeset HALODB:1764329779748 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_e_mig_gtt_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_e_mig_gtt_audit.sql:null:af52a8ddaf279a83d678bb10c9688ae4dbae22ef:create

create or replace editionable trigger halodb.trg_gom_e2br3_e_mig_gtt_audit after
    insert or update or delete on halodb.gom_e2br3_e_mig_gtt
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
            if nvl(:old.event_id,
                   '-1') <> nvl(:new.event_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_ID',
                    p_page_id          => 241,
                    p_value            => :new.event_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.event_id,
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

            if nvl(:old.e_i_2_1b,
                   '-1') <> nvl(:new.e_i_2_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B',
                    p_page_id          => 241,
                    p_value            => :new.e_i_2_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.e_i_2_1b,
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

            if nvl(:old.g_k_9_i_3_1a,
                   '-1') <> nvl(:new.g_k_9_i_3_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_1A',
                    p_page_id          => 241,
                    p_value            => :new.g_k_9_i_3_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_3_1a,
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

            if nvl(:old.g_k_9_i_3_1b,
                   '-1') <> nvl(:new.g_k_9_i_3_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_1B',
                    p_page_id          => 241,
                    p_value            => :new.g_k_9_i_3_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_3_1b,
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

            if nvl(:old.g_k_9_i_3_2a,
                   '-1') <> nvl(:new.g_k_9_i_3_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_2A',
                    p_page_id          => 241,
                    p_value            => :new.g_k_9_i_3_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_3_2a,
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

            if nvl(:old.g_k_9_i_3_2b,
                   '-1') <> nvl(:new.g_k_9_i_3_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_2B',
                    p_page_id          => 241,
                    p_value            => :new.g_k_9_i_3_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_9_i_3_2b,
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
            if :old.event_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.event_id,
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

            if :old.e_i_2_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'E_I_2_1B',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.e_i_2_1b,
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

            if :old.g_k_9_i_3_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_1A',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_3_1a,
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

            if :old.g_k_9_i_3_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_1B',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_3_1b,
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

            if :old.g_k_9_i_3_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_2A',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_3_2a,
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

            if :old.g_k_9_i_3_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_9_I_3_2B',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_9_i_3_2b,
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

alter trigger halodb.trg_gom_e2br3_e_mig_gtt_audit enable;

