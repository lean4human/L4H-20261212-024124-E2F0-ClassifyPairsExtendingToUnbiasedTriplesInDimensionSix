# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Which mutually unbiased pairs extend to triples in dimension six?

## Original statement

    Prove or disprove that for every complex Hadamard matrix $H$ of order six, the pair of bases $\{I_6,H\}$ extends to three pairwise mutually unbiased bases of $\mathbb{C}^6$ if and only if $H$ is equivalent to a member of the two-parameter Fourier family $F_6^{(2)}$, its transpose family $(F_6^{(2)})^{\mathsf{T}}$, or the two-parameter Szöllősi family $X_6^{(2)}$.

## Source or original work

    Daniel McNulty and Stefan Weigert, Mutually Unbiased Bases in Composite Dimensions – A Review, arXiv version two, Conjecture Eight dot One, page sixty-one.

## Definitions and assumptions

    A complex Hadamard matrix of order six is a unitary $6\times6$ matrix all of whose entries have modulus $1/\sqrt{6}$. A matrix represents the orthonormal basis given by its columns. Two orthonormal bases are mutually unbiased when the squared modulus of the inner product of every cross-basis pair of vectors is $1/6$. Thus an extension of $\{I_6,H\}$ to a triple is a complex Hadamard matrix $K$ of order six for which $H^\dagger K$ is also complex Hadamard.
    
    Hadamard equivalence means that $H=P_1D_1KD_2P_2$ for permutation matrices $P_1,P_2$ and diagonal unitary matrices $D_1,D_2$.
    
    Put $\omega=e^{2\pi i/3}$. The Fourier family consists of the following matrices with $x$ and $y$ ranging independently over the complex unit circle. Its transpose family consists of their ordinary transposes.
    
    $$
    \frac{1}{\sqrt{6}}
    \begin{pmatrix}
    1&1&1&1&1&1\\
    1&-\omega^2x&\omega&-x&\omega^2&-\omega x\\
    1&\omega y&\omega^2&y&\omega&\omega^2y\\
    1&-1&1&-1&1&-1\\
    1&\omega^2x&\omega&x&\omega^2&\omega x\\
    1&-\omega y&\omega^2&-y&\omega&-\omega^2y
    \end{pmatrix}
    $$
    
    The Szöllősi family consists of the following matrices, where $x,y,u,v$ lie on the complex unit circle and satisfy $x+y+(xy)^{-1}+u+v+(uv)^{-1}=0$. With $\alpha=x+y+(xy)^{-1}$, the triples $x,y,(xy)^{-1}$ and $u,v,(uv)^{-1}$ are the roots, counted with multiplicity, of $z^3-\alpha z^2+\overline{\alpha}z-1$ and the same polynomial with $\alpha$ replaced by $-\alpha$, respectively.
    
    $$
    \frac{1}{\sqrt{6}}
    \begin{pmatrix}
    1&1&1&1&1&1\\
    1&x^2y&xy^2&\frac{xy}{uv}&uxy&vxy\\
    1&\frac{x}{y}&x^2y&\frac{x}{u}&\frac{x}{v}&uvx\\
    1&uvx&uxy&-1&-uxy&-uvx\\
    1&\frac{x}{u}&vxy&-\frac{x}{u}&-1&-vxy\\
    1&\frac{x}{v}&\frac{xy}{uv}&-\frac{xy}{uv}&-\frac{x}{v}&-1
    \end{pmatrix}
    $$

## Source attribution

Authors: Daniel McNulty, Stefan Weigert

Location: Conjecture Eight dot One in subsection Eight dot One on page sixty-one of the review, arXiv version two.

McNulty and Weigert state the conjecture after reporting the numerical evidence of M. Matolcsi, Á. K. Matszangosz, D. Varga and M. Weiner. The review credits F. Szöllősi for the construction that extends every pair from his two-parameter family. It also reports the rigorous one-parameter construction of P. Jaming, M. Matolcsi, P. Móra, F. Szöllősi and M. Weiner for certain Fourier pairs.

Previous manuscript commit: `55b31bcf787de503527af132c89146004ef2d6d4`

## 中文题面

证明或否证下列猜想。对每个六阶复 Hadamard 矩阵 $H$，基对 $\{I_6,H\}$ 可扩张成 $\mathbb{C}^6$ 中三组两两互无偏的基，当且仅当 $H$ 等价于双参数 Fourier 族 $F_6^{(2)}$、其转置族 $(F_6^{(2)})^{\mathsf{T}}$ 或双参数 Szöllősi 族 $X_6^{(2)}$ 的某个成员。
