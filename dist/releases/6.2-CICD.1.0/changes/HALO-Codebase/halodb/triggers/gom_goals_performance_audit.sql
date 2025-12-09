-- liquibase formatted sql
-- changeset HALODB:1764329735411 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\gom_goals_performance_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/gom_goals_performance_audit.sql:null:416d5b2603123a97a36bcfc6f46a194be0609a32:create

create or replace editionable trigger halodb.gom_goals_performance_audit after
    insert or update or delete on halodb.gom_goals_performance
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
            if nvl(:old.goal_comments,
                   '-1') <> nvl(:new.goal_comments,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'GOAL_COMMENTS',
                    p_page_id          => 600,
                    p_value            => :new.goal_comments,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.goal_comments,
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

            if nvl(:old.perf_jan_notes,
                   '-1') <> nvl(:new.perf_jan_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'GOAL_COMMENTS',
                    p_page_id          => 600,
                    p_value            => :new.perf_jan_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_jan_notes,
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

            if nvl(:old.perf_feb_notes,
                   '-1') <> nvl(:new.perf_feb_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_FEB_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_feb_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_feb_notes,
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

            if nvl(:old.perf_mar_notes,
                   '-1') <> nvl(:new.perf_mar_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_MAR_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_mar_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_mar_notes,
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

            if nvl(:old.perf_apr_notes,
                   '-1') <> nvl(:new.perf_apr_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_APR_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_apr_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_apr_notes,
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

            if nvl(:old.perf_may_notes,
                   '-1') <> nvl(:new.perf_may_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_MAY_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_may_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_may_notes,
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

            if nvl(:old.perf_jun_notes,
                   '-1') <> nvl(:new.perf_jun_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_JUN_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_jun_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_jun_notes,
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

            if nvl(:old.perf_jul_notes,
                   '-1') <> nvl(:new.perf_jul_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_JUL_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_jul_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_jul_notes,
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

            if nvl(:old.perf_aug_notes,
                   '-1') <> nvl(:new.perf_aug_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_AUG_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_aug_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_aug_notes,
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

            if nvl(:old.perf_sep_notes,
                   '-1') <> nvl(:new.perf_sep_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_SEP_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_sep_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_sep_notes,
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

            if nvl(:old.perf_oct_notes,
                   '-1') <> nvl(:new.perf_oct_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_OCT_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_oct_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_oct_notes,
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

            if nvl(:old.perf_nov_notes,
                   '-1') <> nvl(:new.perf_nov_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_NOV_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_nov_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_nov_notes,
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

            if nvl(:old.perf_dec_notes,
                   '-1') <> nvl(:new.perf_dec_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_DEC_NOTES',
                    p_page_id          => 600,
                    p_value            => :new.perf_dec_notes,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_dec_notes,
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
            if nvl(:old.goal_comments,
                   '-1') <> nvl(:new.goal_comments,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'GOAL_COMMENTS',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.goal_comments,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_jan_notes,
                   '-1') <> nvl(:new.perf_jan_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'GOAL_COMMENTS',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_jan_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_feb_notes,
                   '-1') <> nvl(:new.perf_feb_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_FEB_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_feb_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_mar_notes,
                   '-1') <> nvl(:new.perf_mar_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_MAR_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_mar_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_apr_notes,
                   '-1') <> nvl(:new.perf_apr_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_APR_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_apr_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_may_notes,
                   '-1') <> nvl(:new.perf_may_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_MAY_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_may_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_jun_notes,
                   '-1') <> nvl(:new.perf_jun_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_JUN_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_jun_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_jul_notes,
                   '-1') <> nvl(:new.perf_jul_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_JUL_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_jul_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_aug_notes,
                   '-1') <> nvl(:new.perf_aug_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_AUG_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_aug_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_sep_notes,
                   '-1') <> nvl(:new.perf_sep_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_SEP_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_sep_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_oct_notes,
                   '-1') <> nvl(:new.perf_oct_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_OCT_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_oct_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_nov_notes,
                   '-1') <> nvl(:new.perf_nov_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_NOV_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_nov_notes,
                    p_interactive_grid => 0,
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

            if nvl(:old.perf_dec_notes,
                   '-1') <> nvl(:new.perf_dec_notes,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PERF_DEC_NOTES',
                    p_page_id          => 600,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.perf_dec_notes,
                    p_interactive_grid => 0,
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

alter trigger halodb.gom_goals_performance_audit enable;

