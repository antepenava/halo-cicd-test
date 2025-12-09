-- liquibase formatted sql
-- changeset HALODB:1764329801938 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_event_listedness_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_event_listedness_audit.sql:null:164d6d20d417d6dfda8acf5cbb4257441db70c3f:create

create or replace editionable trigger halodb.trg_gom_event_listedness_audit after
    insert or update or delete on halodb.gom_event_listedness
    for each row
declare
    record_version             number;
    decode_value               varchar2(4000 char);
    decode_value_old           varchar2(4000 char);
    decode_label               apex_application_page_items.label%type;
    l_revision_only            number;
    decode_value_event         varchar2(500);
    decode_value_product       varchar2(500);
    decode_value_event_product varchar(1000);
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
            begin
                select
                    g_k_2_2
                into decode_value_product
                from
                    gom_e2br3_g_k
                where
                    id = :new.product_id;

            exception
                when others then
                    null;
            end;

            begin
                select
                    e_i_1_2
                into decode_value_event
                from
                    gom_e2br3_e
                where
                    id = :new.event_id;

            exception
                when others then
                    null;
            end;

            decode_value_event_product := ' ('
                                          || decode_value_product
                                          || ' - '
                                          || decode_value_event
                                          || ')';
            if nvl(:old.product_id,
                   '-1') <> nvl(:new.product_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_ID',
                    p_page_id          => 643,
                    p_value            => :new.product_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_id,
                    p_interactive_grid => 1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label || decode_value_event_product,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.event_id,
                   '-1') <> nvl(:new.event_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_ID',
                    p_page_id          => 643,
                    p_value            => :new.event_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.event_id,
                    p_interactive_grid => 1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label || decode_value_event_product,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.assessment,
                   '-1') <> nvl(:new.assessment,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ASSESSMENT',
                    p_page_id          => 643,
                    p_value            => :new.assessment,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.assessment,
                    p_interactive_grid => 1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label || decode_value_event_product,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.datasheet_name,
                   '-1') <> nvl(:new.datasheet_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DATASHEET_NAME',
                    p_page_id          => 643,
                    p_value            => :new.datasheet_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.datasheet_name,
                    p_interactive_grid => 1,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label || decode_value_event_product,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(:old.master_id) + 1;
            begin
                select
                    g_k_2_2
                into decode_value_product
                from
                    gom_e2br3_g_k
                where
                    id = :old.product_id;

            exception
                when others then
                    null;
            end;

            begin
                select
                    e_i_1_2
                into decode_value_event
                from
                    gom_e2br3_e
                where
                    id = :old.event_id;

            exception
                when others then
                    null;
            end;

            decode_value_event_product := ' ('
                                          || decode_value_product
                                          || ' - '
                                          || decode_value_event
                                          || ')';
            if :old.product_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_ID',
                    p_page_id          => 643,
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
                    decode_label || decode_value_event_product,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.event_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_ID',
                    p_page_id          => 643,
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
                    decode_label || decode_value_event_product,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.assessment is not null then
                halo.get_audit_values(
                    p_source_name      => 'ASSESSMENT',
                    p_page_id          => 643,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.assessment,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label || decode_value_event_product,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.datasheet_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'DATASHEET_NAME',
                    p_page_id          => 643,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.datasheet_name,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label || decode_value_event_product,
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

alter trigger halodb.trg_gom_event_listedness_audit enable;

