Delivery-date: Thu, 17 Dec 2026 17:33:51 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeEQR-002xc9-2h
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 17:33:51 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3A68E205AA0
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 17:33:47 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="1PB/HEpo";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YaHjpkSd;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797525227; a=rsa-sha256;
	cv=pass;
	b=ISuR5bwdjz6WQTD/PBAT0MHZuVULnFPCgIQOcKcY64a/dT71MHVP8hDv33z6I9H5L8QWqP
	IzDXSUZyz7VTIZCdP2wAO3rlVStWWvYlxyDHv/ajF/ZFjB3yNPDH32yGLp914aJSasotGa
	RyHMQVhH2fgjegY0RBN7rJYVWaxeZzLtWhkcASMgY6WjzMI0Se6mcKT2UgvSRI8ys00tix
	vzcnVeaHIeMZC46NGHXCRs1JMqrZcW4OMxiHCnqt5h8gTbsV4vzuUVfiChoBgao+ewPESx
	z7nQquOFiq4gZ+7cJrYBVWZbN+cVHDISovZ9rPu8ZsO9goh47+RY+FY3HzaQEA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="1PB/HEpo";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YaHjpkSd;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797525227;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:in-reply-to:in-reply-to:
	 references:references:list-id:list-help:list-unsubscribe:
	 list-subscribe:list-post:dkim-signature;
	bh=/56smlTK4KOhpERYsjS0U/xbLeazoceUtCWrb01pNI0=;
	b=U4gzQju0zi1U/OPBtyG5yTEZByc0fsb8vYvoWu+wbMJU7EphzJu/GZgEFqeR3G2aQXMItq
	aBWNJs0cPNOO9dd1eiJt9FvXmGyXZQTF7Rz4upOW4+49yAceYQV5kEwnHbfhvZRmi1lrjD
	N1S2WvBg8KIAFexCKcIl0Rrkqr+gv+RZU6dIAjn5EDffAN/IWr0DL28OZOYDhVc6v/KUTa
	6jvmipUjpBiL3/znLXcADkv/4huvNqH8D82avKVYx0V7J19DTHSZostGVkP3nSqLWuG/gM
	hbbsj4EWc24Psh5sW7BzBZ0vLuxOg7P/3Ci0Sb/vqKw03addvAVYhpqE8+lEcg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/56smlTK4KOhpERYsjS0U/xbLeazoceUtCWrb01pNI0=; b=1PB/HEpoE57pfA9ka3e2AX3VQt
	1Zg3gvapOZm2XVbMsIJRoRo9ayCPMgqyRQlzGEtYYIxLwioqF5wmTvP4ph6llU48fX/inDdz6R7Ig
	pKsHo6M8F27NsfaZkEuXqijRyPFiQ9wJIvB97fqV7+J51CnWXW8TB55QUVeeHAGM8OVxy2Os1Ql3c
	pWjdwmxQoYW20P8xoSV1gxzWc+7zk1i8uSM2iVfB5fxGR4vF3rSJlDqeEAkDYxuPWxC1eDiarEFgY
	87YQ+YdVnTB0LZsBucPWJjIcvXNa8abZkGLKfgHszyKrseBEMyYBd/RToszQwZN2Y0/qfoLwbCtlu
	1DYeTUJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEP9-0000000HO7C-0M0F;
	Thu, 17 Dec 2026 16:32:31 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEP6-0000000HO6W-0hZS
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 16:32:29 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1214622c88.1
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 08:32:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525147; cv=none;
        d=google.com; s=arc-20260327;
        b=X/uZ3wM6yOpNbMZHfrUtG+Z1RmeFPztEYPVt+qbykes8wb4AEVuuZPD4GkprCUXErG
         XTJt6wUDIbMpx5011biLIRfFABfju7USbiG0cyVrchrKkgUTatnrHuMdgNEPzbGz93g5
         jPESXsP3wtwEU4YIp3OCMmaRY5VstiSCTYkmUBYOrzT/mQHYNSr0KktoVU5cm6hI4P9j
         t9o6ggHcFpsSRjAKLejf39ZnYVC+NwRoVV3RVncUK/+ZT+mJiaeqEkjBiUvW96yzZ2Qx
         mUocBJGus3RabNMVXCwG0VAepJfazaxUQjAyzXaU7ZJO1lAMCsK/SQHkVKTKbGTqaNhZ
         uOlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/56smlTK4KOhpERYsjS0U/xbLeazoceUtCWrb01pNI0=;
        fh=7Yiba8wXx+vLUz4ud+g5VaEZLPel68E1Fvl1EGss/6I=;
        b=d/rUjYAeXlWemfQRHgT2GDD9ES+1fu2loxfUIeAnTnREjy7aDFCsbzQGwa9V0aW22W
         Vy5t/yATukh8dhLEyD0NDpnvOyBD3/nvc8nHGVNe0P72eSk5Phjx676HnzK3AHSlLCD4
         sY5050USURWV+Mw3NpX6yfNpfUahFYiWq6t3V2qs/2tzyuVqUlGxKiFilgq9mbGH56mZ
         HSiX2cxzwyPC0M+FoqEd7KDQuNPPZ8JWBwyGYCt5EOT9sidoND46D4nR0sydFNmpLZqP
         CjrohK8ityArs+nlYWAw6GoxA78ifxE6JlGp6TEK8/73fWfF7ab5DBhhuX/EC59wE9V7
         +H7Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797525147; x=1798129947; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/56smlTK4KOhpERYsjS0U/xbLeazoceUtCWrb01pNI0=;
        b=YaHjpkSduvnuyxCl4CU4M5DnDs2khCkHLjjqiL68SmfXgRIxs496fi28ZQIE7ecq0h
         RiPTANsdqvyZCWnU9EL3AG4iCZS8ZWELdUa1pN19pjDUhkOvKeRjDGCT4LspmdlLM58y
         yOguZ+YIhD6N4AQS5/rMUBB4b/v6A78aih957HwgHLi21i886sFgMG7G8hUY/SVJzC0C
         MhJluLxkHopYQh48YEAvKX4VYJLeS33upYCuALxN7r4PIvOiOyxBBne9r4AiBSCs2XAS
         MWy21JOmohagifA4tIKmL3eGihLQRWj3UhQHK7iKSRfq6hA70tswgGw/0QXwIjO4d5iE
         kppA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525147; x=1798129947;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/56smlTK4KOhpERYsjS0U/xbLeazoceUtCWrb01pNI0=;
        b=re3/FNw6gla/8a0RWIw0mYOO09dCX8MW4ck8h2jMHbooBRU813y1oolRWS8E63i9DH
         uRBuvcAmSEZBg6NJIr7/SGwV2JEbQff8PgXPHr69MIELvL/O+OMGVC8XGQwRXkY+z+uL
         ObQlSDifuMQ9tuwq1ZUcyL1AQ7GhiLX93HkZsQ05WipsEWBumNH1JMQSCmDfuu7LRV+Y
         xCTGs4+cyn8fTpAJm6SRVgUxFQHjLe8SYJloFZlUXDjOc9A2Kal2znLOtIy5X7C4/Rt+
         ei1X5ul51OGnlcEZO5TUtto/rb/5Cl/MrxnKzU8iAoEaTh/BvlN0ZDCq1C2sb81jUM/s
         YTXw==
X-Gm-Message-State: AB4q+uEXZyZR728+hQACrxcctJhbZh136IcEq2bW+2f+lXUIjPLfT3Rn
	LPj7tFr4BPt6fD6LOsG+p7ETo/4Rhg9Rv1IM94shD9o6t9GL453M75ok+9ZCFr0E/iUuKvrVSdW
	0aqFMzEALydoUSNkG7yG3mOrR4m/rt2FPqAYIXP02RA==
X-Gm-Gg: AZFdTZdan9ZBYyxp711ByqKxOn4lOTL57BVeeyYF/QnRV5ffBgYLdy11V7srsfKEEy6
	dwIb8ehMxwdKEqgSW9xIHjLyUxtL9RjeDAR2sop8f113BW4uYwveD89UzGN/AHPG1aT/mZBInJI
	gYEzo/vGxfHbWEolZqbhsJOjD5s/XY22HQeZPUPega8adyHWT5e/m9OnYu4Tv7PXta75O2c5n/8
	RuNrGDb2LNNZRf+/20jn1E3HDxDlQYAdF4ok0EbDI/mfASb17MjkcHNbEnQRvqBr6N377EjrQfI
	Dj5Hhr7CAQXWlYCIzPScE38tZnOc99ixV+SfIrDgYANZ0SEhmt4ZZRw1k6KWo3+EnDVpN8/Js2f
	dWGQqmFMc21ME6uriqFts/8HiaYw571m3cqZKCW9G6zch9rU9vLYRUV9iVnqNxqMt9rGJzgTG9m
	rAiJpaxsGbJQfyh/GlYqt5UA/B0BglR/PFM2zrCVaO
X-Received: by 2002:a05:701a:6942:10b0:1b3:abd2:2eb2 with SMTP id
 a92af1059eb24-1bc0a41061cmr1947296c88.10.1797525146682; Thu, 17 Dec 2026
 08:32:26 -0800 (PST)
MIME-Version: 1.0
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com> <e3df6ddd-e268-4e90-aa1d-82a3dadb0df4@pengutronix.de>
In-Reply-To: <e3df6ddd-e268-4e90-aa1d-82a3dadb0df4@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Thu, 17 Dec 2026 19:32:14 +0300
X-Gm-Features: Aa3M54o1kZYRGDUaDKXLlg0yR0uH3XmlCfKcKFW3c6fu6s0U0_M62JR4pClEs6Y
Message-ID: <CAP1tNvRZ9rZGz05qFFfU+dY6dVq5f_jtgzv9F_YED3wSO=W25A@mail.gmail.com>
Subject: Re: [PATCH 0/9] powerpc: fix the gcc and clang builds of the powerpc defconfigs
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_083228_205514_39B63114 
X-CRM114-Status: GOOD (  26.93  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Ahmad, ... > On 12/17/26 4:41 PM, Alexander Shiyan wrote:
    > > A series of fixes found while building the powerpc defconfigs with LLVM=1
    > > next to GCC. > > > > Three commits are about the compiler: two hand [...]
    
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:1232 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 3A68E205AA0
X-Spamd-Result: default: False [-9.99 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	BAYES_HAM(-0.08)[63.11%];
	HAS_LIST_UNSUB(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROMTLD(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	NEURAL_HAM(-0.00)[-1.000];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	MISSING_XM_UA(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::1232:received]
X-Rspamd-Action: no action
X-Stat-Signature: qhiij1df94t4151mbcpqym5boyy7f3iq

Hi Ahmad,

...
> On 12/17/26 4:41 PM, Alexander Shiyan wrote:
> > A series of fixes found while building the powerpc defconfigs with LLVM=1
> > next to GCC.
> >
> > Three commits are about the compiler: two hand written builtins that clash
> > with the compiler headers, a flag that clang rejects, and a set of macros
> > that need cc-option and as-option probes.
> >
> > The rest is about the linker scripts. The QEMU ppce500 entry code was
> > placed by a wildcard that also matched the init section, and the output
> > format has to be selected explicitly now that the mpc85xx boards share a
> > script.
> >
> > Two differences of ld.lld are handled once for the architecture in
> > arch/powerpc/include/asm/barebox.lds.h. An object that only GNU ld loads by
> > itself has to be named with INPUT(); this covers the entry object of
> > pcm030 and the entry and reset vector objects of mpc85xx. And an
> > unmentioned exception frame section is placed wherever ld.lld likes, which
> > moves the entry code away from TEXT_BASE on pcm030 and eats address space
> > the DA923RC image does not have, so the section is discarded. The mpc85xx
> > script also masks the address after the reset vector, because ld.lld does
> > not wrap it back to zero at the 4 GiB boundary.
> >
> > All six powerpc defconfigs build with GCC and with ld.lld, and both
> > linkers place the entry code at the same address in every image. The rest
> > of .text is not byte identical, because the two linkers order the input
> > sections of the read-only data differently, and the image does not care.
> >
> > checkpatch reports errors for the two new macros. They are false
> > positives - the tool parses the linker script syntax as C;
> > `--ignore COMPLEX_MACRO,SPACING` brings both patches to 0 errors.
>
> I haven't looked through the patches yet, but I notice that you did not
> touch the Github workflows: Could you extend
> .github/workflows/test-labgrid-pytest.yml with a LLVM-enabled build to
> counteract future bitrot?

I have never used the workflows myself, so I would not know where to start
and how they are wired. In theory I could look into it, but I would rather
not send a CI change I cannot verify.

> Also, is LLVM for other architectures something you are working towards
> or do you just have a sweet spot for PowerPC in particular?

No plan behind it, I am afraid. I am ill at the moment and decided to
spend the time building defconfigs. Since I already use clang for my other
projects, I started checking barebox with it too, and a group of issues
showed up that could be closed in one go, so I sent them together. It is a
ready series of accumulated fixes, not a statement about which
architecture matters - there are other series waiting in the same way.

Thanks!


