Delivery-date: Fri, 18 Dec 2026 15:35:51 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ3n-003GZF-11
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:35:51 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id A9520205AA0
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:35:46 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Y6cNsv2C;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lUmLBdRU;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604547; a=rsa-sha256;
	cv=none;
	b=HS+ikdWumjToO7Z42m8CJfstAKM4O+qEw/RrWETHuY7Qlbd/282hVjkIFMeMVtvoVCI9lN
	03UOlO4zuuNb8pLAaSEi87In782JhhW6VrOtrjN5u7JTRek+gQkrlors4iqSHff5U2Nnf0
	dt3jmINqSx7rR2T073CvSzKmVrDRcDk0BtPH11Ie/mCxj+MrnQmWNAiMEmmj4rzmHqGSgh
	xxQ5/zMrLQu16uAhfKkGsxXYhoXd84ohKFtQff3tR7IFn6Cks6J7+r6sWUS6PbDxiss+JN
	lWCy1Sl/wOJ1xuBZB8TCvR/Cvx3NvmGgy+WSiFM4gYjBzUQDxy2Zi9+Ldqsdgg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Y6cNsv2C;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lUmLBdRU;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604547;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=iRVRL3uAq2ju9WhtyRuaz0uoxT+6XEbyARkH3+S2RVI=;
	b=ELjqXc0rVsnddcnb2Gl2vLkJU2Z6Wf8VrCxLtbKOjIxTpTzd0KJKdUzpeNH6T1AgyktmXp
	wijQ2BXVHKYSk6/z2BoCqnB6Tzy3CgKmFymKpqHDbgu5i/JwqjE+V+VbZO4sRUBgVNqyuE
	mZRX/IRTjNeIdscj6YWHiBvkUTSslMTzzZWacKHYI6yEhz2UHHUzK+KXlkwosBfN47sXgI
	WVJFak201H3rCiMr/9mGdHHhj2lV+zEiJ536au5C8O2yYq2p/zZNcIACTThdRPSpP0Xa8Y
	41ZXggRoTK2BRmneYhElmyrUkzduayr351V6t7oDPmAbRH91dHpXOxkBL5cfnA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iRVRL3uAq2ju9WhtyRuaz0uoxT+6XEbyARkH3+S2RVI=; b=Y6cNsv2CnFKELim/YhHGJ/Wp9N
	vyinhJ3mrLjNXBLNvyedWp6onE8Pg7se2TaIxUYVu2Mi3ZgrcYOVV7cs4X8qaOmg5CpwIRc+9fm1E
	yp4I/nI/G22bb1gqBMaAAYljF8qLA2d/7Rhy5zJrmlT67resSgLvF0Eo0iEJSekHhGdYPlIbkMNFy
	jDB0M/wYqDc8r2A/FUsF1Iv8I+Ztn6ryvF+GUuR5kB+vjBucDusm7oIaVgj/Ehw5sfXBGMwxDNgxv
	re+AFRyi9CT/rzjKthEV7FJmvUbIZbqAiNf3Iwb+W4J5uO3KhbALkQxJ0uvrlil3quh5oK9DDzT1K
	BYLThsyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXur-00000002Yy0-3L6v;
	Fri, 18 Dec 2026 13:22:33 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXuo-00000002Ywd-2kiO
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:31 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so13872245e9.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600148; x=1798204948; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iRVRL3uAq2ju9WhtyRuaz0uoxT+6XEbyARkH3+S2RVI=;
        b=lUmLBdRU1fC3QIKGnaBZ1bo6yPRxY5L0OACDfHye2asfLT6msdIfcLe28y0Z4aQgoi
         PvQ7rj0bSmjNfIEEKTF2yHqI7PFTvroug+oj/Ss2FcFnKuJhOsEBuVbiWuz0Tqoq7LT2
         fmvjkm1zAyf+dq7JYS6CReFvc47h4Nghr/NmuXCoJX8Q/t1NZ9HSWvzCY4CjN81DFHXR
         QkGlwkuIzUTKpxgPfoQI6loB4xdopSSPR3TE6MMDOiUxjO0zHDCur+oKzgIBtIjkvy6j
         IdmMgCFFNQqnllzdkpIFJP6wBZ7WJQnHECuHWjwhOStnZyGx9WrkBebCI0eUNOWadutj
         wHSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600148; x=1798204948;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iRVRL3uAq2ju9WhtyRuaz0uoxT+6XEbyARkH3+S2RVI=;
        b=SP7ct3vzr4NPSwZu9GKL4ofjr1yOzpZCnVF3iA7fKYYi/oJp0C1YY26EIyHAf3h1bd
         M1DWea4+F3fRXFu6VoBDN8qgejMSZZTjFqPssTGde2rLbb9Hygqm5aMKJnTBZDWJx0B7
         R8qsTzBY0ZWU8iRiDhebLRqN/xz0EK+wYO9yH3opWH7RMBTbvSRE3We0F6hkfFJl50LF
         UGXZ3NBHJN86IL7J7Hv4diX0A0d2SxVxiOiiZDkdl7AANAS6BPiCWH91ImMxeh5pb9bO
         rpCKhtpDnnN0nUaGT4S8QZnp4kaIatguHIVwq62EqZrHpoN8AqR+mxH9+ef7SHDIYLyV
         N6Pw==
X-Gm-Message-State: AB4q+uEYPhBzcpMxMbEKKsgE+5mnIvLGVdyYQwV0DeVYrVLOxZlkErwA
	VYO+aWCSlzxajSy9OxLVKn6jVpOZWoVJHdxWS969PFnpLyGrvRdCj5n7cXL944hz
X-Gm-Gg: AZFdTZfgiFPAqzmz5cYtvcpzf15d2MASa+yWq4/AKFbXzJIO/tVXd3LCo+ewb+Ud1Ap
	2nPPCOIG9TNv0kj9VtdMU+5y8WUZt58MW5QDLCLbH1PtobAzsiCIrxFhdeFeA8/xTsw8g8zIxAD
	5+FZ4mwQ8zBI4qQwKcDmVUPs5f3Cwona8zo17vaBDXno6M86/200c8JIIcg1uejInGEoGbZwImP
	oKGynEeu9D7IGFSmUowd0rGIaTmsF+ktpqKM3Ca+/RQuAgFX7z0NRGH9ESEz+iQcFQr/5KFVrAP
	b+ebLxxGJWLe5yRgUdScs2vb7Be7Spdi2TCU7CgVWg2F28tWRxqn8G3+cdCeZ25Z1XcM7O91qwT
	/GJcq6B6yQ5De/oXPlaWa8qq/m42zZBsg/n4FGSUHAlAwBkLUDbis4Gflo67fCL/NQMGy5oPs9A
	z6HoraYxCubG12fD4BYA/WsJUly3aW1j80cAGBBMhtLg57le1ekPmRVCW2342Uc9UpNMNvcJFMd
	FWFKp9DYd0YDkHdd9LNnoqOUm1oXyEsbOSdjPqUQVv0J2/ug5DthhA/zdfmWAFJTkpbN6Ww49VF
	pd8dA7SeWTOTA3lXHFFs9GSIsY+9JN/ZtH1k1ivODe5Sk30sqrRQ9W/w5/qaDYV8IgqjH1OPazp
	Xlwp/vouD+YO7eNxUoK7OKCw4A0NazrBThvbD
X-Received: by 2002:a05:600c:1394:b0:4bd:9564:39bd with SMTP id 5b1f17b1804b1-4bd9e0dbd56mr93897995e9.29.1797600148207;
        Fri, 18 Dec 2026 05:22:28 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:27 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 00/14] powerpc: fix the gcc and clang builds of the powerpc defconfigs
Date: Fri, 18 Dec 2026 16:22:06 +0300
Message-ID: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052230_709278_3DD52EDA 
X-CRM114-Status: GOOD (  11.69  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The powerpc defconfigs do not build with clang. This series
    makes all six of them build with gcc and with clang. The mpc85xx startup
   code uses three constructs the clang integrated assembler does not accept,
    even though it implements BookE otherwise: the three operand form of cmpl,
    dcbtls and dcblc. It also alig [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32d listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: A9520205AA0
X-Spamd-Result: default: False [-5.67 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	BAYES_HAM(-0.06)[61.76%];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	FORGED_SENDER_MAILLIST(0.00)[];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32d:received];
	FROM_HAS_DN(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: q6xchduyqry7xzkkjg478h55tnhhc95m

The powerpc defconfigs do not build with clang. This series makes all six
of them build with gcc and with clang.

The mpc85xx startup code uses three constructs the clang integrated
assembler does not accept, even though it implements BookE otherwise:
the three operand form of cmpl, dcbtls and dcblc. It also aligns the
exception vectors with '&' applied to the location counter, which clang
rejects. The first two mnemonics are fixed by using the canonical spelling
and by removing dead code that was the only user of dcblc; dcbtls has no
usable replacement and its loop runs before a stack exists, so the opcode
is hand coded the way ppc-opcode.h does it in the kernel.

CONFIG_RELOCATABLE is hidden for powerpc with clang: it asks for
-mrelocatable, which clang does not have, and in_ram() would then walk an
empty fixup table and silently skip the second relocation pass. The flag
handling gets a matching fix: a binary that cannot be relocated has no
reason to be position independent, so the non relocatable branch now asks
for -fno-pic. That also takes clang off its PIC default, which cost an
extra indirection on every global access and pushed owc_da923rc past the
end of its address space.

The rest is the flag and linker script work that was already in v1.

Changes in v2:
  - add the RELOCATABLE gate for clang
  - generate non PIC code when the binary is not relocatable
  - fix cmpl, dcbtls, dcblc and the vector alignment in start.S
  - reorder so that a gcc bisect lands in a working tree at every commit;
    clang only starts to build once the assembly is fixed

checkpatch reports "Macros with complex values should be enclosed in
parentheses" for one hunk. That is a false positive: the macro expands to
an assembler directive, which the C parser cannot know about.

-- 
2.56.1



