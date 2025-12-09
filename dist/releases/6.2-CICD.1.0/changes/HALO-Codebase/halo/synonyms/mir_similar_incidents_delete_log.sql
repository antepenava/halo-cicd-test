-- liquibase formatted sql
-- changeset HALO:1764328992864 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_similar_incidents_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_similar_incidents_delete_log.sql:null:4c3dfd446b51bbb43ecc947fe4d347b6302e2eea:create

create or replace editionable synonym halo.mir_similar_incidents_delete_log for halodb.vw_mir_similar_incidents_delete_log;

