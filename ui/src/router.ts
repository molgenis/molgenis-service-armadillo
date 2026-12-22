import { createRouter, createWebHashHistory } from "vue-router";
import Projects from "@/views/Projects.vue";
import ProjectsExplorer from "@/views/ProjectsExplorer.vue";
import Users from "@/views/Users.vue";
import Profiles from "@/views/Profiles.vue";
import Login from "@/views/Login.vue";
import Actuator from "@/views/Actuator.vue";
import Workspaces from "@/views/Workspaces.vue";
import RemoteFiles from "@/views/RemoteFiles.vue";
import System from "@/views/System.vue";
import Request from "@/views/Request.vue";

const routes = [
  {
    path: "/",
    redirect: "/projects",
  },
  {
    path: "/projects-explorer",
    redirect: "/projects",
  },
  {
    path: "/users",
    name: "users",
    component: Users,
  },
  {
    path: "/workspaces",
    name: "workspaces",
    component: Workspaces,
  },
  {
    path: "/projects",
    name: "projects",
    component: Projects,
  },
  {
    path: "/login",
    name: "login",
    component: Login,
  },
  {
    path: "/projects-explorer/:projectId/:folderId?/:fileId?",
    name: "projects-explorer",
    component: ProjectsExplorer,
  },
  {
    path: "/profiles",
    name: "profiles",
    component: Profiles,
  },
  {
    path: "/metrics",
    name: "metrics",
    component: Actuator,
  },
  {
    path: "/logs",
    name: "logs",
    component: RemoteFiles,
  },
  {
    path: "/r/:apiVersion?",
    name: "invalid request",
    component: Request,
  },
  {
    path: "/r/:apiVersion/:user/:requestData?",
    name: "request",
    component: Request,
  },
  {
    path: "/r/:apiVersion/:user",
    name: "request 2",
    component: Request,
  },
  {
    path: "/control",
    name: "control",
    component: System,
  },
];

const router = createRouter({
  history: createWebHashHistory(),
  routes,
});

export default router;
