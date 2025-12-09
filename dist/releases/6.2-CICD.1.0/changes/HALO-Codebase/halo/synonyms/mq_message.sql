-- liquibase formatted sql
-- changeset HALO:1764328999054 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mq_message.sql
-- sqlcl_snapshot src/database/halo/synonyms/mq_message.sql:null:0b891e42139854c98a1d0f4fe8dcdeed6bbadefe:create

create or replace editionable synonym halo.mq_message for halodb.vw_mq_message;

