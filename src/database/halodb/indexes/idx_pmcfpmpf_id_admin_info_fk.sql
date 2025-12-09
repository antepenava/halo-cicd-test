create index halodb.idx_pmcfpmpf_id_admin_info_fk on
    halodb.mir_pmcfpmpf_id (
        mir_admin_info_id
    );


-- sqlcl_snapshot {"hash":"f0c811f525d3df35fe19edbc12e17f9f93ab87b0","type":"INDEX","name":"IDX_PMCFPMPF_ID_ADMIN_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_PMCFPMPF_ID_ADMIN_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_PMCFPMPF_ID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_ADMIN_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}