-- liquibase formatted sql
-- changeset HALODB:1764329175076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_signal_topic_trend_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_signal_topic_trend_entity_id.sql:null:7cb4ab06ed947bd292ecc94215e9a7585ab93afa:create

create index halodb.idx_mart_signal_topic_trend_entity_id on
    halodb.mart_signal_topic_trend (
        entity_id
    );

