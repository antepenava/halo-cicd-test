-- liquibase formatted sql
-- changeset HALODB:1764329092309 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_trend_desc_master_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_trend_desc_master_revision.sql:null:b66dcbbdfa8eee7c9d420b9332cf3aa3d696bd6b:create

create unique index halodb.ak_mir_trend_desc_master_revision on
    halodb.mir_trend (
        master_id,
        revision,
        entity_id
    );

