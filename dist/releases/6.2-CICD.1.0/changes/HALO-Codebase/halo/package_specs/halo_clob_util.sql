-- liquibase formatted sql
-- changeset HALO:1764246440372 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\halo_clob_util.sql
-- sqlcl_snapshot src/database/halo/package_specs/halo_clob_util.sql:null:baf73a93500102934304396de20dc4ac92ee372d:create

create or replace package halo.halo_clob_util as
/******************************************************************************
   NAME:       HALO_CLOB_UTIL
   PURPOSE:    Package provides clob string handling utilities that are not 
			   part of DBMS_CLOB

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   1.0   2024/05/20  CA   	  Initial package procedures / utility
                                - REGEXP_SUBSTR_CLOB   CLOB equivalent function to regexp_substr   for string operation
                                - TRIM_CLOB            CLOB equivalent function to trim - however at the moment only for trainling characters implemented.

******************************************************************************/
    function regexp_substr_clob (
        p_clob            in clob,
        p_pat             in varchar2,
        p_start_pos       in integer default 1,
        p_occurance       in integer default 1,
        p_match_parameter in varchar2 default null
    ) return varchar2;

    function trim_clob (
        p_action    in varchar2 default 'TRAILING',
        p_trim_char in varchar2,
        p_clob      in clob
    ) return clob;

end halo_clob_util;
/

