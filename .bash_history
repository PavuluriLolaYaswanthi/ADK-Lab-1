cloudshell workspace ~
gcloud storage cp -r gs://qwiklabs-gcp-03-5d2ca2f63215-bucket/adk_tools .
export PATH=$PATH:"/home/${USER}/.local/bin"
python3 -m pip install google-adk[extensions] -r adk_tools/requirements.txt
cd ~/adk_tools
cat << EOF > langchain_tool_agent/.env
GOOGLE_GENAI_USE_VERTEXAI=TRUE
GOOGLE_CLOUD_PROJECT=qwiklabs-gcp-03-5d2ca2f63215
GOOGLE_CLOUD_LOCATION=us-central1
MODEL=gemini-2.5-flash
EOF

cp langchain_tool_agent/.env crewai_tool_agent/.env
cp langchain_tool_agent/.env function_tool_agent/.env
cp langchain_tool_agent/.env vertexai_search_tool_agent/.env
adk web
adk run crewai_tool_agent
tail -F /tmp/agents_log/agent.latest.log
adk web
