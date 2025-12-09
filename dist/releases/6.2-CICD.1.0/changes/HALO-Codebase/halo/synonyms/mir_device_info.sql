-- liquibase formatted sql
-- changeset HALO:1764328989501 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_device_info.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_device_info.sql:null:a7e074f3d03682fe5da45545da56045cc2bdeddf:create

create or replace editionable synonym halo.mir_device_info for halodb.vw_mir_device_info;

