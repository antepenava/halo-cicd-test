-- liquibase formatted sql
-- changeset HALO:1764328985152 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_intl_ord_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_intl_ord_delete_log.sql:null:c35601f811c4d21c45757c363980ee4e4dc6a586:create

create or replace editionable synonym halo.meddra_intl_ord_delete_log for halodb.vw_meddra_intl_ord_delete_log;

