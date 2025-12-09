-- liquibase formatted sql
-- changeset HALO:1764328965986 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_ack_imp_queue.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_ack_imp_queue.sql:null:d563bdc0081a0e4a8479d9e72dc7aa9c9cbf7411:create

create or replace editionable synonym halo.gom_e2br3_ack_imp_queue for halodb.vw_gom_e2br3_ack_imp_queue;

