-- liquibase formatted sql
-- changeset HALODB:1764329168573 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_formulation_usage_classification_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_formulation_usage_classification_e.sql:null:c0cfa3e0f658ad4cd3a008d3e697953801f077e6:create

create index halodb.idx_idf_formulation_usage_classification_e on
    halodb.idf_formulation (
        usage_classification,
        entity_id
    );

