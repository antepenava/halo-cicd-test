-- liquibase formatted sql
-- changeset HALODB:1764329682183 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idap_files_to_include_always.sql
-- sqlcl_snapshot src/database/halodb/tables/idap_files_to_include_always.sql:null:5a53cc51acbff1b19ae6538a51861af8274f0ecb:create

create table halodb.idap_files_to_include_always (
    file_name    varchar2(256 char) not null enable,
    mime_type    varchar2(128 char) not null enable,
    file_content blob,
    entity_id    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.pk_idap_files_to_include_always_file_name on
    halodb.idap_files_to_include_always (
        file_name
    );

alter table halodb.idap_files_to_include_always
    add constraint pk_idap_files_to_include_always_file_name
        primary key ( file_name )
            using index halodb.pk_idap_files_to_include_always_file_name enable;

