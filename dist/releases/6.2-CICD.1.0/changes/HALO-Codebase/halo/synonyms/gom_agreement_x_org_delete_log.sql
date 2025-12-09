-- liquibase formatted sql
-- changeset HALO:1764328962074 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_agreement_x_org_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_agreement_x_org_delete_log.sql:null:28649a8d7d43c370657d974de4da1136051cc41e:create

create or replace editionable synonym halo.gom_agreement_x_org_delete_log for halodb.vw_gom_agreement_x_org_delete_log;

