create index halodb.idx_gom_orgentity_x_study_last_modified_date on
    halodb.gom_orgentity_x_study (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"81b0cc031eb560cd0e0df1501b1e6c2f85f5c746","type":"INDEX","name":"IDX_GOM_ORGENTITY_X_STUDY_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ORGENTITY_X_STUDY_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITY_X_STUDY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}