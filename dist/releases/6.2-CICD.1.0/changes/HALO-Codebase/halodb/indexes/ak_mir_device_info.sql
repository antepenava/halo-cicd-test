-- liquibase formatted sql
-- changeset HALODB:1764329091703 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_device_info.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_device_info.sql:null:03115ada497dfd383af9a7bf1ededbe6834d3817:create

create unique index halodb.ak_mir_device_info on
    halodb.mir_device_info (
        master_id,
        revision,
        entity_id
    );

