-- liquibase formatted sql
-- changeset HALO:1764328982130 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\idap_substance_group_report_hitlist.sql
-- sqlcl_snapshot src/database/halo/synonyms/idap_substance_group_report_hitlist.sql:null:e083e350789e1f0f964918fc6ec14d064aa23ccb:create

create or replace editionable synonym halo.idap_substance_group_report_hitlist for halodb.vw_idap_substance_group_report_hitlist;

