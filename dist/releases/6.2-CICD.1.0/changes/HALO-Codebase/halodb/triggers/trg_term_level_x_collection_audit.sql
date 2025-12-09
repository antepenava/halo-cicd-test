-- liquibase formatted sql
-- changeset HALODB:1764329881132 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_term_level_x_collection_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_term_level_x_collection_audit.sql:null:8be8341645df5fc5590db35dffa4cca979a0e1f5:create

create or replace editionable trigger halodb.trg_term_level_x_collection_audit after
    insert or update or delete on halodb.term_level_x_collection
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- Bypass audit if the update is not made by an end user (i.e. updated via interface). Assuming cases are upversioned before updating.
        select
            count(1)
        into l_revision_only
        from
            halo.halo_audit_rev_only
        where
            master_id = :old.collection_id;

        if (
            inserting
            and ( l_revision_only = 0 )
        )
        or updating then
            record_version := halo.gom_current_record_version(:new.collection_id) + 1;
            if nvl(:old.term_name,
                   -1) <> nvl(:new.term_name,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'TERM_NAME ('
                    || :new.term_name
                    || ')',
                    :new.term_name,
                    :new.collection_id,
                    record_version,
                    :old.term_name
                );

            end if;

            if nvl(:old.code,
                   -1) <> nvl(:new.code,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'CODE ('
                    || :new.term_name
                    || ')',
                    :new.code,
                    :new.collection_id,
                    record_version,
                    :old.code
                );
            end if;

            if nvl(:old.term_level,
                   -1) <> nvl(:new.term_level,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'TERM_LEVEL ('
                    || :new.term_name
                    || ')',
                    :new.term_level,
                    :new.collection_id,
                    record_version,
                    :old.term_level
                );
            end if;

            if nvl(:old.selection_type,
                   -1) <> nvl(:new.selection_type,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'SELECTION_TYPE ('
                    || :new.term_name
                    || ')',
                    (
                        case :new.selection_type
                            when 'I' then
                                'Inclusion'
                            when 'E' then
                                'Exclusion'
                            else
                                null
                        end
                    ),
                    :new.collection_id,
                    record_version,
                    (
                        case :old.selection_type
                            when 'I' then
                                'Inclusion'
                            when 'E' then
                                'Exclusion'
                            else
                                null
                        end
                    )
                );
            end if;

            if nvl(:old.path,
                   -1) <> nvl(:new.path,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'PATH ('
                    || :new.term_name
                    || ')',
                    :new.path,
                    :new.collection_id,
                    record_version,
                    :old.path
                );
            end if;

            if nvl(:old.category,
                   -1) <> nvl(:new.category,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'CATEGORY ('
                    || :new.term_name
                    || ')',
                    :new.category,
                    :new.collection_id,
                    record_version,
                    :old.category
                );
            end if;

            if nvl(:old.scope,
                   -1) <> nvl(:new.scope,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'SCOPE ('
                    || :new.term_name
                    || ')',
                    (
                        case :new.scope
                            when 0 then
                                'Full Hierarchy'
                            when 1 then
                                'Broad'
                            when 2 then
                                'Narrow'
                            when 3 then
                                'Child Narrow'
                            else
                                null
                        end
                    ),
                    :new.collection_id,
                    record_version,
                    (
                        case :old.scope
                            when 0 then
                                'Full Hierarchy'
                            when 1 then
                                'Broad'
                            when 2 then
                                'Narrow'
                            when 3 then
                                'Child Narrow'
                            else
                                null
                        end
                    )
                );
            end if;

            if nvl(:old.weight,
                   -1) <> nvl(:new.weight,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'WEIGHT ('
                    || :new.term_name
                    || ')',
                    :new.weight,
                    :new.collection_id,
                    record_version,
                    :old.weight
                );
            end if;

            if nvl(:old.language_code,
                   -1) <> nvl(:new.language_code,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'LANGUAGE_CODE ('
                    || :new.term_name
                    || ')',
                    :new.language_code,
                    :new.collection_id,
                    record_version,
                    :old.language_code
                );
            end if;

            if nvl(:old.meddra_version,
                   -1) <> nvl(:new.meddra_version,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'MEDDRA_VERSION ('
                    || :new.term_name
                    || ')',
                    :new.meddra_version,
                    :new.collection_id,
                    record_version,
                    :old.meddra_version
                );
            end if;

            if nvl(:old.mq,
                   -1) <> nvl(:new.mq,
                              -1) then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'MQ ('
                    || :new.term_name
                    || ')',
                    :new.mq,
                    :new.collection_id,
                    record_version,
                    :old.mq
                );
            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(:old.collection_id) + 1;
            if :old.term_name is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'TERM_NAME ('
                    || :old.term_name
                    || ')',
                    '[Deleted]',
                    :old.collection_id,
                    record_version,
                    :old.term_name
                );

            end if;

            if :old.code is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'CODE ('
                    || :old.term_name
                    || ')',
                    '[Deleted]',
                    :old.collection_id,
                    record_version,
                    :old.code
                );
            end if;

            if :old.term_level is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'TERM_LEVEL ('
                    || :old.term_name
                    || ')',
                    '[Deleted]',
                    :old.collection_id,
                    record_version,
                    :old.term_level
                );
            end if;

            if :old.selection_type is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'SELECTION_TYPE ('
                    || :old.term_name
                    || ')',
                    '[Deleted]',
                    :old.collection_id,
                    record_version,
                    (
                        case :old.selection_type
                            when 'I' then
                                'Inclusion'
                            when 'E' then
                                'Exclusion'
                            else
                                null
                        end
                    )
                );
            end if;

            if :old.path is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'PATH ('
                    || :old.term_name
                    || ')',
                    '[Deleted]',
                    :old.collection_id,
                    record_version,
                    :old.path
                );
            end if;

            if :old.category is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'CATEGORY ('
                    || :old.term_name
                    || ')',
                    '[Deleted]',
                    :old.collection_id,
                    record_version,
                    :old.category
                );
            end if;

            if :old.scope is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'SCOPE ('
                    || :old.term_name
                    || ')',
                    '[Deleted]',
                    :old.collection_id,
                    record_version,
                    (
                        case :old.scope
                            when 0 then
                                'Full Hierarchy'
                            when 1 then
                                'Broad'
                            when 2 then
                                'Narrow'
                            when 3 then
                                'Child Narrow'
                            else
                                null
                        end
                    )
                );
            end if;

            if :old.weight is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'WEIGHT ('
                    || :old.term_name
                    || ')',
                    '[Deleted]',
                    :old.collection_id,
                    record_version,
                    :old.weight
                );
            end if;

            if :old.language_code is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'LANGUAGE_CODE ('
                    || :old.term_name
                    || ')',
                    '[Deleted]',
                    :old.collection_id,
                    record_version,
                    :old.language_code
                );
            end if;

            if :old.meddra_version is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'MEDDRA_VERSION ('
                    || :old.term_name
                    || ')',
                    '[Deleted]',
                    :old.collection_id,
                    record_version,
                    :old.meddra_version
                );
            end if;

            if :old.mq is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'MQ ('
                    || :old.mq
                    || ')',
                    '[Deleted]',
                    :old.term_name,
                    record_version,
                    :old.mq
                );
            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_term_level_x_collection_audit enable;

