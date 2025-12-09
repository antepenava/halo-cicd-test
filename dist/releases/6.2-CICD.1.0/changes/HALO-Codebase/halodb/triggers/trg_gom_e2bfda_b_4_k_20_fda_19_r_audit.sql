-- liquibase formatted sql
-- changeset HALODB:1764329750610 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2bfda_b_4_k_20_fda_19_r_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2bfda_b_4_k_20_fda_19_r_audit.sql:null:aaba9b157c9b263ac0e8ccd239e5096b18de1a22:create

create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_audit after
    insert or update or delete on halodb.gom_e2bfda_b_4_k_20_fda_19_r
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000);
    decode_value_old varchar2(4000);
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
            if nvl(:old.b_4_k_20_fda_19_1a,
                   '-1') <> nvl(:new.b_4_k_20_fda_19_1a,
                                '-1') then
                halo.get_audit_values(
                    p_item_name        => 'P690_B_4_K_20_FDA_19_1A',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_19_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.b_4_k_20_fda_19_1a,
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

            if nvl(:old.b_4_k_20_fda_19_1b,
                   '-1') <> nvl(:new.b_4_k_20_fda_19_1b,
                                '-1') then
                halo.get_audit_values(
                    p_item_name        => 'P690_B_4_K_20_FDA_19_1B',
                    p_page_id          => 690,
                    p_value            => :new.b_4_k_20_fda_19_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.b_4_k_20_fda_19_1b,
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
            record_version := halo.gom_current_record_version(:old.master_id) + 1;
            if :old.b_4_k_20_fda_19_1a is not null then
                halo.get_audit_values(
                    p_item_name        => 'P690_B_4_K_20_FDA_19_1A',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_19_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_19_1a,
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

            if :old.b_4_k_20_fda_19_1b is not null then
                halo.get_audit_values(
                    p_item_name        => 'P690_B_4_K_20_FDA_19_1B',
                    p_page_id          => 690,
                    p_value            => :old.b_4_k_20_fda_19_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.b_4_k_20_fda_19_1b,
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

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_audit enable;

