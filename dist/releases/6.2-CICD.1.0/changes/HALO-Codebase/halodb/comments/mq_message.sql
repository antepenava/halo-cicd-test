-- liquibase formatted sql
-- changeset halodb:1764246567775 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\mq_message.sql
-- sqlcl_snapshot src/database/halodb/comments/mq_message.sql:null:1b3b107e75f650c0ac0b4a432bc0228ce4d7eff1:create

comment on column halodb.mq_message.mq_message_id is
    'Surrogate Primary Key.';

