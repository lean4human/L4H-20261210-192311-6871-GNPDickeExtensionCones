# Gulati–Nechita–Park Question 8.20 on Dicke-state extension cones

## Original statement

For mixtures of Dicke states, is the fully PPT Bose extension cone for the complete graph $\mathcal K_r$ equal to the corresponding $r-1$-leaf star extension cone for every local dimension $n\ge 1$ and every $r\ge 2$? In the notation of Question 8.20, determine whether
$$
\mathsf{PPTBExt}_{n}^{(\mathcal K_r)}
=
\mathsf{PPTBExt}_{n}^{(r-1)},\qquad r\ge 2.
$$
Equivalently, for every coefficient family in the assumptions, does $\rho$ admit a fully PPT star extension exactly when it admits a fully PPT complete-graph extension?

## Source or original work

Aabhas Gulati, Ion Nechita and Sang-Jun Park, Positive maps and extendibility hierarchies from copositive matrices, arXiv:2509.15201v4, DOI 10.48550/arXiv.2509.15201. Question 8.20 in Section 8 asks about fully PPT Bose extensions of Dicke-state mixtures. See Section 2 for Dicke states, Definition 8.1 for star extensions and Section 8.2 for complete-graph extensions.

## Definitions and assumptions

Let $n\ge1$ and $r\ge2$ be integers. In the standard basis of $\mathbb C^n$, put $D_{ii}=e_i\otimes e_i$ and $D_{ij}=(e_i\otimes e_j+e_j\otimes e_i)/\sqrt2$ for $i<j$. For any real weights $Y_{ij}\ge0$ indexed by $1\le i\le j\le n$, put
$$
\rho=\sum_{1\le i\le j\le n}Y_{ij}|D_{ij}\rangle\langle D_{ij}|.
$$
The weights may all be zero. Use unnormalized operators and ordinary unnormalized partial traces. Write $\Pi_k$ for the orthogonal projector onto $\operatorname{Sym}^k(\mathbb C^n)$ and designate register $1$ as the root. A fully PPT extension is positive semidefinite and its partial transpose in the standard tensor basis on every nonempty proper subset of the $r$ registers is positive semidefinite.

A star extension is a fully PPT operator $E$ on $(\mathbb C^n)^{\otimes r}$ such that $(I\otimes\Pi_{r-1})E(I\otimes\Pi_{r-1})=E$ and every root–leaf marginal equals $\rho$. A complete-graph extension is a fully PPT operator $F$ on the same space satisfying $\Pi_r F\Pi_r=F$ and having marginal $\rho$ on every pair of distinct registers.

## Source attribution

Authors: Aabhas Gulati, Ion Nechita, Sang-Jun Park

Location: arXiv:2509.15201v4, Section 8, Question 8.20 (HTML anchor #S8.Thmtheorem20).

Gulati, Nechita and Park posed the Dicke-state question in arXiv:2509.15201v4. The marginal-to-global Bose support argument is credited to Hansenne, Xu, Kraft and Gühne (arXiv:2108.02732v1, p. 4 and Appendix D, Lemma 8, p. 12). TrureTuring’s DickeExtension.result at commit 5f1bb01d92f79c036c93b564d2a7931573620ef4 proves the full Dicke-cone equivalence (lines 689–713).

Previous manuscript commit: `b2590bb3a1a272ba20c4a5e3bbb783bfea23b4b7`

## 中文题面

对任意局部维数 $n\ge1$ 和寄存器数 $r\ge2$，Dicke 态混合物在完全图 $\mathcal K_r$ 上的全 PPT 玻色扩张锥，是否等于有 $r-1$ 个叶节点的星形图所对应的扩张锥？用原文第 8.20 问的记号，所问等式为
$$
\mathsf{PPTBExt}_{n}^{(\mathcal K_r)}
=
\mathsf{PPTBExt}_{n}^{(r-1)},\qquad r\ge 2.
$$
也就是说，对每组满足假设的系数，$\rho$ 存在全 PPT 星形扩张是否等价于它存在全 PPT 完全图扩张？

## 中文假设

设整数 $n\ge1$、$r\ge2$。取 $\mathbb C^n$ 的标准基，令 $D_{ii}=e_i\otimes e_i$，当 $i<j$ 时令 $D_{ij}=(e_i\otimes e_j+e_j\otimes e_i)/\sqrt2$。对任意以 $1\le i\le j\le n$ 为指标的实权重 $Y_{ij}\ge0$，令
$$
\rho=\sum_{1\le i\le j\le n}Y_{ij}|D_{ij}\rangle\langle D_{ij}|.
$$
允许所有权重同时为零。算子与通常的偏迹均采用不归一化的约定。记 $\Pi_k$ 为到 $\operatorname{Sym}^k(\mathbb C^n)$ 的正交投影，指定寄存器 $1$ 为根。全 PPT 扩张本身为半正定，并且对 $r$ 个寄存器的每个非空真子集，在标准张量积基中取部分转置后仍为半正定。

星形扩张是在 $(\mathbb C^n)^{\otimes r}$ 上满足 $(I\otimes\Pi_{r-1})E(I\otimes\Pi_{r-1})=E$ 的全 PPT 算子 $E$，其每个根与叶之间的二体边缘均等于 $\rho$。完全图扩张是同一空间上满足 $\Pi_r F\Pi_r=F$ 的全 PPT 算子 $F$，其任意两个不同寄存器的边缘均等于 $\rho$。

## 中文来源说明

Aabhas Gulati、Ion Nechita 与 Sang-Jun Park，《Positive maps and extendibility hierarchies from copositive matrices》，arXiv:2509.15201v4，DOI 10.48550/arXiv.2509.15201。第 8 节第 8.20 问询问 Dicke 态混合物的全 PPT 玻色扩张。Dicke 态见第 2 节，星形扩张见定义 8.1，完全图扩张见第 8.2 节。

## Mathematical value

On the Dicke cone, the equality makes complete-graph and star extension feasibility equivalent at each common register count. The cited proof uses the same positive operator in both directions and preserves every partial-transpose inequality.

## 中文价值说明

在 Dicke 锥上，该等式说明对每个共同的寄存器数，完全图扩张与星形扩张的可行性等价。所引证明在两个方向均沿用同一个半正定算子，保留每个部分转置不等式。

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Learn how Lean4Human verifies and credits proofs, and see who contributed the first accepted solutions. [Lean4Human Story](https://lean4human.org/en/story) · [Community Honors Leaderboard](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，也可以查看首证贡献者。[Lean4Human 的故事](https://lean4human.org/zh/story) · [社区荣誉榜](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[用户中心](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
