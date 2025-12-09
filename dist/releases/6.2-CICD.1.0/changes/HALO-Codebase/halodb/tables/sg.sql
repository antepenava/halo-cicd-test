-- liquibase formatted sql
-- changeset HALODB:1764329716962 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\sg.sql
-- sqlcl_snapshot src/database/halodb/tables/sg.sql:null:a359698ef5b1ad31730a5358353084f224c8084a:create

create table halodb.sg (
    id        number,
    status    clob,
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

alter table halodb.sg
    add constraint sg_id_nn check ( id is not null ) enable;

