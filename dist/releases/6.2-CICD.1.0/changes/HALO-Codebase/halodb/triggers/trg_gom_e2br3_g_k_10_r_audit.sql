-- liquibase formatted sql
-- changeset HALODB:1764329781448 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_10_r_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_10_r_audit.sql:null:ac9255c1fdf04079a3372b90caa3c9807186fc68:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_10_r_audit after
    insert or update or delete on halodb.gom_e2br3_g_k_10_r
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
            if nvl(:old.g_k_10_r,
                   '-1') <> nvl(:new.g_k_10_r,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_10_R',
                    p_page_id          => 241,
                    p_value            => :new.g_k_10_r,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_10_r,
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

            if nvl(:old.product_id,
                   '-1') <> nvl(:new.product_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_ID',
                    p_page_id          => 241,
                    p_value            => :new.product_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_id,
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

            if nvl(:old.seq_num,
                   '-1') <> nvl(:new.seq_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 241,
                    p_value            => :new.seq_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.seq_num,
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
            if :old.g_k_10_r is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_10_R',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_10_r,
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

            if :old.product_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_id,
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

            if :old.seq_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.seq_num,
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

alter trigger halodb.trg_gom_e2br3_g_k_10_r_audit enable;

