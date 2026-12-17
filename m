Delivery-date: Thu, 17 Dec 2026 20:07:06 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeGok-002zjC-2O
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 20:07:06 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 266D4205A94
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 20:07:02 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=0eMdxyQ1;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UG1ynb1V;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797534422; a=rsa-sha256;
	cv=pass;
	b=EfIuQAJ/MVX3ybKmgPG8xW2MXIMb3gFSXnQdTsax0bkVynGCYmnhp2Nq70+oZ2T/VjU8GS
	tK3RpDowgqSJo0KOMFNmAE3IyLDuGqUC5NtRgh7hrXuekSPTdhKnngOEF9uQaLqVQN7iSX
	3oYpJzHKrd7BDtRFLDaeZ4Sj3/Lqn4GfZHcpyBNRO+xXjH7VxFcGMOKNR/eHrSj9eJPy7P
	ODEAVB6HaNklgU+05PbXrEuDRA9hxjbzEgPDiFvW3A0PCEn7uQ1G0iyjhJQI2pzTsNNUwS
	YXghsO6HthOcnnqET4kfbmSU9ShIGDv8e/oXwS9t6gwDmmooMIkevH25/67WVw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=0eMdxyQ1;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UG1ynb1V;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797534422;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=gccs57Vq4lpN5ElV+Z16LI5H2zLBnmZE8N+8HAgzH4c=;
	b=Qql7/qVmmzffpl+4mRVPgg23vauJ46tTcmbbAeIV+adhnYZkUMLJ8pGx1ErtQu0k0nDvTz
	VatYambDJzjn3Hj0utdIxdEgz4yKy3LsCH9rfWKrXTJfU0Wov12T8NH6Y10aW80JJJS1i+
	Hk0tho2EetvxLJzsjJ0DN8gHtsNdBF8pQHFz4Lk4c6WVkM6S/EbphrR5WRWLRjipER6PLA
	RWS627A6G2vuRPSqLRO8hUrMJfF1rIZ+cVZNNXHIKp218MqHEh82h6NeG0AbuSnq3VkJEw
	BrUqM0xqLJlFMlFXA2VLqTUuu0YxXBuLfkKtMpGAkAGUioIkfh7ic8kaO4J0yA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gccs57Vq4lpN5ElV+Z16LI5H2zLBnmZE8N+8HAgzH4c=; b=0eMdxyQ1J3TI6A
	27TFs8iIDfYJ9yVVRmqduL40roQt+yIxY8dgoz+nfQVqPYFOtdzVzvIWpdGYwLH/48fuQ4lP+nFB0
	FgJQfv13MZIIsLJXMIYsoq734F78pZYSD5AUaacLObAI8DfwP328LF93slqeWnvQExLQhaXfRaR5C
	lBL8s21f1Do7SId2SfaB9uTZmfxlX+tRNNfpAwtTCy6i5z8eDanmQzCOJmdONZ3OwIZ0RDF5vUm9C
	+BLgV/L83UBfANHRU9D0cRV1BCpWw61BfjOJDAy4a2bKhXNips9QgylOU/p2eIH7o03GJYW+EE2cE
	O9CjpMWmzTFZYFuC14kA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGnL-00000000DYf-1hEJ;
	Thu, 17 Dec 2026 19:05:39 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGnH-00000000DY7-39OD
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 19:05:38 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1259165c88.1
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 11:05:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534335; cv=none;
        d=google.com; s=arc-20260327;
        b=ZOPm+WNGLnnD/TnfZfS8ady/703veR0jo3YVfRggLwMcr6RqY8SkvN/QuBMZk31jvU
         Jc48v5vEIEuDirjw/ja3aPZ6GGQ3WI7fonD/OR5m3B01qxt2Yu3qtnJaV7Qd6inK7ldb
         SZDdvmuHXkiplwD2RqARH/dyXPaKgaN1moLt+LV3PIqUyKRzbkeL6sml2XreefuSrghR
         mbvlT/JGeb5p0lcaOaH5KbBugYfzpXTZZYukz4b+AIakB0SaiMmt4kJDJZIoNNaeebXW
         t8rF1OyqLTeAB+PXDMvRaHw36IPjuS0H7BH+v2mkYZ578HqA3gO1CARwMrOxQGVKGBL6
         EopA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gccs57Vq4lpN5ElV+Z16LI5H2zLBnmZE8N+8HAgzH4c=;
        fh=7Yiba8wXx+vLUz4ud+g5VaEZLPel68E1Fvl1EGss/6I=;
        b=iqvCHvlvihBk8DE3nl0QSJWX1g5vTT0rnL73mbL+iQYjkkr5jg++R2gCoyWLB7m5BS
         MpV5/cUxsK8iS1a9ON+Rkt/zW0k61kmSt3+9XZCSDgRtBaZWvg7CheSMCaaXnWiDjv2G
         FNtPi/BLbV+LGG5ktO+fHeuo/G4945mM6iH/gUEJ2KthmiesFB8kVI5td9EOJJhTbiNA
         3bP1NG5K5/EJMxi9eKW/fLHKaqrPL8aJYEBeX5fo7JGmkYzStBJlPMYs0Mxjd5Q4QNqG
         6p6oBlW2DmUIMn3UVPGGXKOrRVPFNinyOtdJ2HTdqcudU2knJ7NhBDVaNVMcN7JsIm5M
         Jd7g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534335; x=1798139135; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gccs57Vq4lpN5ElV+Z16LI5H2zLBnmZE8N+8HAgzH4c=;
        b=UG1ynb1VnsPzdDVpJ1UJVooPUpPRz6RU4hTSBpksaiArpAkIU35bILVew0+etm2Cj1
         Y1uehujLHh69DmX7dmEjJVtVPRfDR7+8Wlmfhxo1n5MpgUlm5QBdCmo2OT8BPQMT1SCD
         +jFIqT1tSektEkDvQoBmjyQRtJKXLE4+tBm5RfIj1pjnloqmo1p7SeMlxXvCjuw+HSpt
         s/nwet/kEza3lZSWpc/AcuG1NPxJUg4WJmEn9BE57kvi7WnalznOP0un+T4m1exbxs/B
         BRstPf92DpXlCFW6e+eq/aH0f/wqxjSh8N5ypvsG6FHqhmZ5UoaSg0hVM60Y7wf2zpvq
         2ADA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534335; x=1798139135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gccs57Vq4lpN5ElV+Z16LI5H2zLBnmZE8N+8HAgzH4c=;
        b=fyFra22Duev9rRFd/o3F4xqA61gg+yWCEeYCYwLcEuRXwczzFJ7f8U+J5AWa/gRBlz
         JVqhnjmDwPbfn3/Vb6Bcbbs+bdNl87Hb9tSW3hz+yHQw/rZKmZnkqHka0tnyE+ZW5iS1
         EkEpcGddfHIJq5Aoc7UOp9Lks3VMKpvmxI4a20gin1UmUmkB2enkYP9TzzFXg5dKsG5B
         5T173X1FOMR0jbVD4LASNI5JYDN5bC2mNgSZcnGwOG1oRM9lNPHfYi+TG8Xk1PyqvsIw
         9epZQiMrkbYssEKUySs30XweWKhzKD+bttQEUxNP2/Mw4yK6603sJjMM7u9UDkFdmbMT
         Qo6w==
X-Gm-Message-State: AB4q+uFBi1eXqVgXITPWKZeEq9aqUx5DI0S2lgcZcH7InYU6LTttPUVu
	JVUraeLnMtvgP11sPt0A+thTTdyfhDDhplyjgVPq78DqRUXHbb9ifmkTWhetGWIRu+MIRss7PgB
	WsudegAhHK9NNXCHZXRRgA6tPA/MHoIJ27mYLiYFW+Q==
X-Gm-Gg: AZFdTZdRrXMoYRO1EqR911WGu0FNL8aE997XJLMoq0TfVVFgFuIjZimnq0GZKbruAxH
	ds8985mzr5LrYY7s/cywl7uNunZV4+Xot1g6BGn0AQbIptqsFMOzANzKFFLTywg8eO1c3xDp65d
	dGWNI3I0lXjn1EWVxTcOnOGG2QGg7niewxBEGwf9sO9WfbI4kcFKMIo73CajdMCOEdYXvi7/JLE
	tmoUjpwoWZKx1WP3nSFxoTV16AO00hODVOyFlsY0LKvqgY3VMKEjbrO/fEFM8/NznI8k58fUUjW
	KvCkuKVSh1XhENE+LXwPxK9G3fD378j9ljIPiR1pDdroTwXdvVjq0AJU+B+L/8arR8pBOPJHrYN
	o3eOA3qHasep/if7NsDJ/KWDZHtDPtxUQpuJ8wiXFCWMz3sbVRFGgAKhUhzQiUoNsa7dmKjyt0d
	lov39IfgQegMr0rWW2AQ==
X-Received: by 2002:a05:701a:814d:20b0:1ba:a4:a0a8 with SMTP id
 a92af1059eb24-1bc0c10b5b9mr2395984c88.27.1797534334565; Thu, 17 Dec 2026
 11:05:34 -0800 (PST)
MIME-Version: 1.0
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
 <e3df6ddd-e268-4e90-aa1d-82a3dadb0df4@pengutronix.de> <CAP1tNvRZ9rZGz05qFFfU+dY6dVq5f_jtgzv9F_YED3wSO=W25A@mail.gmail.com>
 <466fb5c7-7f16-4f61-ac34-400a1f5cc7ae@pengutronix.de>
In-Reply-To: <466fb5c7-7f16-4f61-ac34-400a1f5cc7ae@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Thu, 17 Dec 2026 22:05:22 +0300
X-Gm-Features: Aa3M54q4ivUAlGYRcGY2pzi1y0MRz35BwMG2W2wC5OkX4KirRiCO1X2obwZUd3g
Message-ID: <CAP1tNvQ2RXpgZUU+HRbcnKT83KD0JgOLmq1jw2=PFi5a9bh6cQ@mail.gmail.com>
Subject: Re: [PATCH 0/9] powerpc: fix the gcc and clang builds of the powerpc defconfigs
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_110536_961999_5A0F2DC8 
X-CRM114-Status: GOOD (  31.41  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Ahmad, Interesting thing, that I have not used this before.
    It took me a while to get the fork wiring, but the pull request route works
    - I pushed a branch, the whole matrix ran, and the result was exactly w [...]
    
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:122d listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 266D4205A94
X-Spamd-Result: default: False [-12.90 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.95%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	FORGED_SENDER(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::122d:received];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_SENDER_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	MID_RHS_MATCH_FROMTLD(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	MISSING_XM_UA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim]
X-Rspamd-Action: no action
X-Stat-Signature: 4rfxrxwoh791zbn9umkdztmp7aqdiw1t

Hi Ahmad,

Interesting thing, that I have not used this before. It took me a while to
get the fork wiring, but the pull request route works - I pushed a branch,
the whole matrix ran, and the result was exactly what I needed to see.

So I added one entry that builds sandbox_defconfig with LLVM=3D1. The matri=
x
key is handled the same way as the existing fragment one, and the test
result name includes it too, otherwise the two sandbox runs publish under
the same check name. The CI container provides clang and ld.lld, so
exporting LLVM=3D1 is all it takes.

Sandbox is the only architecture that builds with LLVM=3D1 on current maste=
r,
so I started with it. Powerpc can be added right after this series of mine
lands - the compiler flags are fixed there, and the last thing in the way
is the BookE cache nemonics in arch/powerpc/cpu-85xx/start.S, which I still
have to rewrite. The other architectures should be added the same way, one
at a time, as each becomes buildable.

Thanks!

=D1=87=D1=82, 17 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 19:39, Ahm=
ad Fatoum <a.fatoum@pengutronix.de>:
>
> Hello Alexander,
>
> On 12/17/26 5:32 PM, Alexander Shiyan wrote:
> >> On 12/17/26 4:41 PM, Alexander Shiyan wrote:
> >> I haven't looked through the patches yet, but I notice that you did no=
t
> >> touch the Github workflows: Could you extend
> >> .github/workflows/test-labgrid-pytest.yml with a LLVM-enabled build to
> >> counteract future bitrot?
> >
> > I have never used the workflows myself, so I would not know where to st=
art
> > and how they are wired. In theory I could look into it, but I would rat=
her
> > not send a CI change I cannot verify.
>
> Open a pull request on Github against https://github.com/barebox/barebox
> and it will run that workflows as well as others. There's already a
> powerpc configuration in the test matrix, so you just need to add one
> more, but with LLVM=3D1 as env var. The container already contains
> LLVM/clang and sets LLVM_SUFFIX, so exporting LLVM=3D1 is all you need to
> have it build with LLVM/clang.
>
> >> Also, is LLVM for other architectures something you are working toward=
s
> >> or do you just have a sweet spot for PowerPC in particular?
> >
> > No plan behind it, I am afraid. I am ill at the moment and decided to
> > spend the time building defconfigs. Since I already use clang for my ot=
her
> > projects, I started checking barebox with it too, and a group of issues
> > showed up that could be closed in one go, so I sent them together. It i=
s a
> > ready series of accumulated fixes, not a statement about which
> > architecture matters - there are other series waiting in the same way.
>
> Wishing you a speedy recovery and thanks for taking on this cleanup. :)
> clang/llvm support for RISC-V/ARM has been a feature that has been
> requested more than once in the past.
>
> Cheers,
> Ahmad
>
> >
> > Thanks!
>
> --
> Pengutronix e.K.                  |                             |
> Steuerwalder Str. 21              | http://www.pengutronix.de/  |
> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
>


