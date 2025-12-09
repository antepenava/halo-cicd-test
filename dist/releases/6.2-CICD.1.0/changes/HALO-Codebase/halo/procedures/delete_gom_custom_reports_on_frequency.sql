-- liquibase formatted sql
-- changeset HALO:1764246454536 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\delete_gom_custom_reports_on_frequency.sql
-- sqlcl_snapshot src/database/halo/procedures/delete_gom_custom_reports_on_frequency.sql:null:2f7dc6b0c4fd59e3eba5d057568df84ff6aae389:create

create or replace procedure halo.delete_gom_custom_reports_on_frequency (
    p_master_id    in number,
    p_revision     in number,
    p_frequency_id in number
)
    /******************************************************************************************************************
	File Name     : DELETE_GOM_CUSTOM_REPORTS_ON_FREQUENCY
	Purpose       : To delete from tables GOM_CUSTOM_REPORT_ANALYSIS and GOM_CUSTOM_REPORTS_WORKSHEET_RPTS,
                    as well as connected tables GOM_CUSTOM_REPORTS_WORKSHEET_COMPUTATION, GOM_CUSTOM_REPORTS_WORKSHEET_CONDITIONS, GOM_CUSTOM_REPORTS_WORKSHEET_GROUP_BY, GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT, GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT_AGG and GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT_SORT
	Input         : 
	Change Log    : 1.0 Goran Kutlaca, 01-JUL-2024, Initial version
					1.1 Goran Kutlaca, 04-JUL-2024, Kept looking only if the analysis is on the same APP_ID, FREQUENCY_ID, MASTER_ID, REVISION and ENTITY_ID,
													as it's required for multiple users to be able to continue others work
	******************************************************************************************************************/ is    
    --l_app_user          VARCHAR2(200) := v('APP_USER');
    l_entity_id number := sys_context('halo_ctx', 'HALO_ENTITY_ID');
    l_app_id    number := v('APP_ID');
    l_page_id   number := v('APP_PAGE_ID');
    l_session   varchar2(200) := v('APP_SESSION');
begin
    if p_frequency_id is not null then
        delete from gom_custom_report_analysis
        where
                frequency_id = p_frequency_id
            and entity_id = l_entity_id
            and flow_id = l_app_id
           --AND PAGE_ID = l_page_id
           --AND APPLICATION_USER = l_app_user
            and master_id = p_master_id
            and revision = p_revision;
        -- Data from GOM_CUSTOM_REPORTS_WORKSHEET_RPTS, GOM_CUSTOM_REPORTS_WORKSHEET_COMPUTATION, GOM_CUSTOM_REPORTS_WORKSHEET_CONDITIONS, GOM_CUSTOM_REPORTS_WORKSHEET_GROUP_BY, GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT, GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT_AGG and GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT_SORT
        -- will be deleted on cascade delete
    end if;
end;
/

