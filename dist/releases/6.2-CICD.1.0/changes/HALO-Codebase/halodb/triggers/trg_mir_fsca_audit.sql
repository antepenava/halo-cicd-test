-- liquibase formatted sql
-- changeset HALODB:1764329845884 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_fsca_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_fsca_audit.sql:null:09476808bf0420ae42fefdc6cbf2e5371341329b:create

create or replace editionable trigger halodb.trg_mir_fsca_audit after
    insert or update or delete on halodb.mir_fsca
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
            if nvl(:old.att_fsn_english_flag,
                   '-1') <> nvl(:new.att_fsn_english_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ATT_FSN_ENGLISH_FLAG',
                    p_page_id          => 241,
                    p_value            => :new.att_fsn_english_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.att_fsn_english_flag,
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

            if nvl(:old.att_fsn_nat_flag,
                   '-1') <> nvl(:new.att_fsn_nat_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ATT_FSN_NAT_FLAG',
                    p_page_id          => 241,
                    p_value            => :new.att_fsn_nat_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.att_fsn_nat_flag,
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

            if nvl(:old.att_fsn_other_flag,
                   '-1') <> nvl(:new.att_fsn_other_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ATT_FSN_OTHER_FLAG',
                    p_page_id          => 241,
                    p_value            => :new.att_fsn_other_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.att_fsn_other_flag,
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

            if nvl(:old.att_fsn_other_text,
                   '-1') <> nvl(:new.att_fsn_other_text,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ATT_FSN_OTHER_TEXT',
                    p_page_id          => 241,
                    p_value            => :new.att_fsn_other_text,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.att_fsn_other_text,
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

            if nvl(:old.att_status,
                   '-1') <> nvl(:new.att_status,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ATT_STATUS',
                    p_page_id          => 241,
                    p_value            => :new.att_status,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.att_status,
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
            if :old.att_fsn_english_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'ATT_FSN_ENGLISH_FLAG',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.att_fsn_english_flag,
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

            if :old.att_fsn_nat_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'ATT_FSN_NAT_FLAG',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.att_fsn_nat_flag,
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

            if :old.att_fsn_other_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'ATT_FSN_OTHER_FLAG',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.att_fsn_other_flag,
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

            if :old.att_fsn_other_text is not null then
                halo.get_audit_values(
                    p_source_name      => 'ATT_FSN_OTHER_TEXT',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.att_fsn_other_text,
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

            if :old.att_status is not null then
                halo.get_audit_values(
                    p_source_name      => 'ATT_STATUS',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.att_status,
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

alter trigger halodb.trg_mir_fsca_audit enable;

