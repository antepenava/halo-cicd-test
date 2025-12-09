-- liquibase formatted sql
-- changeset HALODB:1764329640214 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\data_elements.sql
-- sqlcl_snapshot src/database/halodb/tables/data_elements.sql:null:3ba1ff6098c157903e8d9f9ee67b9774ee756ef2:create

create table halodb.data_elements (
    batch_num                      varchar2(2000 char),
    lv_id                          varchar2(2000 char),
    dataelement_name               varchar2(2000 char),
    updated_unique_element_name    varchar2(2000 char),
    legacy_unique_element_name     varchar2(2000 char),
    status                         varchar2(2000 char),
    dataelement_description        varchar2(2000 char),
    is_master_id                   varchar2(2000 char),
    nullified_date                 varchar2(2000 char),
    factory_value                  varchar2(2000 char),
    is_master_revision             varchar2(2000 char),
    table_name                     varchar2(2000 char),
    table_name_datamart            varchar2(2000 char),
    column_name                    varchar2(2000 char),
    case_comparison_join_statement varchar2(2000 char),
    created_date                   varchar2(2000 char),
    limit_to_group                 varchar2(2000 char),
    limit_to_process               varchar2(2000 char),
    low_threshold                  varchar2(2000 char),
    requirement                    varchar2(2000 char),
    updated_date                   varchar2(2000 char),
    block_distribution             varchar2(2000 char),
    entity_specific_value          varchar2(2000 char),
    is_environment_specific        varchar2(2000 char),
    data_type                      varchar2(2000 char),
    precision                      varchar2(2000 char),
    is_nullable                    varchar2(2000 char),
    action                         varchar2(2000 char),
    col_id                         varchar2(2000 char),
    translation                    varchar2(2000 char),
    db_col_comment                 varchar2(2000 char),
    comments                       varchar2(2000 char)
);

