-- liquibase formatted sql
-- changeset HALODB:1764329682051 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idap_files_to_create_per_sg.sql
-- sqlcl_snapshot src/database/halodb/tables/idap_files_to_create_per_sg.sql:null:91c29197af721b894756ab54eb4f276dfa785a8b:create

create table halodb.idap_files_to_create_per_sg (
    file_type             varchar2(20 char) not null enable,
    file_type_description varchar2(1000 char),
    filename_prefix       varchar2(30 char),
    file_extension        varchar2(10 char) not null enable,
    process_order         number not null enable,
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.pk_idap_files_to_create_per_sg_file_type on
    halodb.idap_files_to_create_per_sg (
        file_type
    );

alter table halodb.idap_files_to_create_per_sg
    add constraint pk_idap_files_to_create_per_sg_file_type
        primary key ( file_type )
            using index halodb.pk_idap_files_to_create_per_sg_file_type enable;

