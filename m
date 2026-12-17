Delivery-date: Thu, 17 Dec 2026 16:47:15 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeDhL-002wgO-11
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 16:47:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id BB5E6202139
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 16:47:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=myX+JJUg;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=r6wBxXaq;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797522431; a=rsa-sha256;
	cv=none;
	b=brEeAxZGceV25r/4KOJA5GNd3tLgHWi/+fLdK9FaIOImCo7+cBB6uqnuRHaq764M13g5NI
	M9x6/osxuntC+AIrm3h9zL/D2f/+ra+jIV+aTFNHLhZsHQeFA9wFpntHCxusZPLwOrYVfP
	AzDfKbp+L7PMxyuUg/GJ4NMs3iLJ7Eoml+a6rMGmIPfsYQ/ApDPxi32hoJDpvVa3ICh9ge
	idgYLxj+cNda1CCklo92jN04MTuOzx8aG0a4O3HOC+91X9qd6v0lmzV7STzuV+lTu8vSp+
	x1uKGteyisr+laYQx4TypaqDln/9G/YAyIm3JBSTTyrmz8yiUpiuBK/f75Vd1A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=myX+JJUg;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=r6wBxXaq;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797522431;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=X9b2ul2mEoYi9DNlZwS800XKRhFcWGb7cTJmVWh3ick=;
	b=gcaGV05k7nW69/6SI7GSdncrv7gXGjhHITYtVPLkCNqkwg/wUg5YpyVAe6Wwn9OQlWPl5v
	GR5G6qtIdy5cFz/N56QURSQZqydQjOqfpim91N8nnbPafQV0D0+hbZJPpv6Ui23YDFwZfo
	8H87zC5M7cjm+mX4G1cDtyEtpxIx57x4OjMk2T3d6r4dGVHM31Sr/8T3F8KB5k4wbrNeTx
	bD2lHsQoPY6ngFc4G7gjIcaPL+rLvTmMhmGxEVfUomPNzY137+rqjX0WlUX5+oIcu1/O9B
	/rBj82XYwgGmn4LFvZDGIupvig46cJMhRDAaq658mHocf/StwaEP9NPz/+L37Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X9b2ul2mEoYi9DNlZwS800XKRhFcWGb7cTJmVWh3ick=; b=myX+JJUgis/KwS
	flLgzRV78+A+6CxXiLh+w4eW0QgmqKG3f30X8qIkGslLs95V7gvjiZUuApchKCYkwsSJTy1PQO3q5
	iAOVy2lvf2e1PeM7NVQM1GPv4rk7BpoZ7mPFRZ7nRgPEut+XIRcnAg1Mt+GW3TxQ/X0bpdrGR5xFD
	H0yaP5h24TE/dGAXHrtAdCdDFysTP67iGoi4WSXDTEkOmYyRxgwyexwK5YI7nORZtmWjGbMn0vqeV
	zNuGKUAb9niyyyGkD3ZSeNAiDKdHvQZzaj4TrdX+B4DTsXGosMFWH/HvW1wNkQ7c1QD6AVoNk+CAw
	21+HQpMFzemzQRrjWFoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcQ-0000000HEK7-2FHn;
	Thu, 17 Dec 2026 15:42:10 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcO-0000000HEH1-2ryy
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 15:42:09 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so9528935e9.1
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 07:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522127; x=1798126927; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9b2ul2mEoYi9DNlZwS800XKRhFcWGb7cTJmVWh3ick=;
        b=r6wBxXaq36e7zwIpuufUOb0ms0aJ8IvwahvZF/r2h3l8hnoAJdWihkbv34eGHLdba5
         bU/enDx2v88MOntBs4NwhsPII8Or+5XC2XxkcqMKAgKc1/6HMT0eGxAO4I0wEBBJwU+P
         OwPwhq5EHrGRek79lTBdQhxet/LhagJmL8z04UHAqZ3bcr6juzPped3wbUZLHtKwrNxk
         v+DPzOH4RT5T2BNfGAnJOnFkH8MWkiF45MreTrexawrx+ncgywfYVzwM4JiBzRUagyTs
         /cZBOHx86ijsiJnoW2W4UI3utb8pTCfIpxPhcpuUZ3WYAEzlq9AgNqeEI+FZ4l4CKleO
         UVZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522127; x=1798126927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X9b2ul2mEoYi9DNlZwS800XKRhFcWGb7cTJmVWh3ick=;
        b=ftpYmNPeIfWT6nUTdPKV+D3in22UGF5og6T6q7Niuh5Md5fpHOXhXSMPQ/vyZtaFNp
         YH4q4U1P9SF7DPDvTJAnJdXuyOnQc4Lragxk0hacNsUj1ZZhtTq7uY9R3r6J09ktYg/B
         X+/SEMWKAhPfdtkN0Z0JhF2dUZEycV++CstBmfdaiYrHj8sRJPD+1SP0Ke3Ge5dnjMVd
         4CmQU+kJVZeJ++/zfcJ21KMifcsNfIvakQGX9VgA7o4Jh5feJtJvV5pqMtEsMeSLXeO/
         OLKMVsb1CwLSWrOq5PRr79nQJLLy2ByeQEDRYKgIdZcM8soQxZECYjBDXSKuYy3uRjAS
         Ywdg==
X-Gm-Message-State: AB4q+uFe0Tg7rVBnxuTgdQtD08yO7diFYkjp6B4pLePeWLk2un3DzbQi
	F8oxCqlVq67dObIeV3ZjNothWJZ4vSN0x+B9gxQDr5yM5Qn8rgzrzwv2loTg1wGA0Zo=
X-Gm-Gg: AZFdTZcyh5rwpzpfYWiXd+24IiQiPX/zgBfHfgof/GJnRniYnim737EydfR/qizP5qm
	Uxar8NwH5YB0uoTJNSB0QBAucRFvwxhmXwpfev0tMUHn1WLDoQiOzG5WiOS6lbeZ5o3gz3i4cho
	Kg1AL9HI3tP75UPGcXUUITcjYu+qWpx5qJXp1H3VobHGds6FTVmRqFQxGVXcNWoveZkMsa+Guu+
	quA1qlS1UMeh/jE2q9uclJBY5/xG/WoENfUZHG6qq0dYj//n/L0f5oq3uzK3wbNtpOtf29EbbV4
	EpgSU2WByM7gFdydhvbmk3188oi/dv5h54TvLFWm6/ZqrkvSwehN7mlAPeuJ2o+/i66wyL39sb6
	cgxrvMkD5U5DbEUC4cj4aBe3mYgkpkCbGP7e01i7humxrcJo8cxkfVJq3Prd5ZULYsPLqinsXjg
	+XOFRqXO3jGD0UKqzS3RALZRlPCo+1oAaiCg/W1ykpKypScGyMXfFqMF+HPQnRnxGI2tc4lKChB
	EHGapaNIk5iR5b0rzZOj//Vd1UoDQjWjxj+DFvyWwUpU/ReaF9VtpNwmTd74hcU6zfEKZcjB+RP
	EKBUaN2zfTMKp9s+dQnQbT5NTlFqmWKea1rfkUWUfXNpvUc9iI+BxaeYRzkvu8WFEeO6eqhX2/H
	pMI+CMTPb1GYTOjNy
X-Received: by 2002:a05:600c:19c6:b0:4a2:1612:637a with SMTP id 5b1f17b1804b1-4bd9e0bf089mr35819715e9.16.1797522126925;
        Thu, 17 Dec 2026 07:42:06 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm140171925e9.6.2026.12.17.07.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:06 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 8/9] powerpc: mpc85xx: wrap the address after the reset vector explicitly
Date: Thu, 17 Dec 2026 18:41:44 +0300
Message-ID: <20261217154145.3859463-9-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074208_743266_F57D951F 
X-CRM114-Status: GOOD (  11.21  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The script continues at RESET_VECTOR_ADDRESS + 0x4 after the
    reset vector. For the boards that place the vector at 0xfffffffc this lands
    exactly on the 4 GiB boundary, and the two linkers disagree abo [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32d listed in]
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
X-Rspamd-Queue-Id: BB5E6202139
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32d:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: mk79nteqbmz83pxuphpnn96xjhfa4nbt

The script continues at RESET_VECTOR_ADDRESS + 0x4 after the reset vector.
For the boards that place the vector at 0xfffffffc this lands exactly on
the 4 GiB boundary, and the two linkers disagree about what happens next:
GNU ld wraps the address back to zero and starts .bss at 0x10, while
ld.lld keeps counting in 64 bits:

  ld.lld: error: section .bss at 0x100000010 of size 0x5770 exceeds
  available address space

Mask the value to 32 bits so both linkers compute the same address. The
existing wrap-around tweak below it then does what it always did.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/mach-mpc85xx/barebox.lds.S | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/mach-mpc85xx/barebox.lds.S b/arch/powerpc/mach-mpc85xx/barebox.lds.S
index 4220d52eaa..c0c3cb81f9 100644
--- a/arch/powerpc/mach-mpc85xx/barebox.lds.S
+++ b/arch/powerpc/mach-mpc85xx/barebox.lds.S
@@ -144,7 +144,12 @@ SECTIONS
     arch/powerpc/cpu-85xx/resetvec.o	(.resetvec)
   } :text = 0xffff
 
-  . = RESET_VECTOR_ADDRESS + 0x4;
+  /*
+   * The reset vector ends exactly at the 4 GiB boundary for the boards that
+   * put it at 0xfffffffc. GNU ld wraps the address back to zero, ld.lld
+   * keeps counting in 64 bits, so mask explicitly to get the same layout.
+   */
+  . = (RESET_VECTOR_ADDRESS + 0x4) & 0xffffffff;
 
 #if (RESET_VECTOR_ADDRESS == 0xfffffffc)
   /* This avoids wrapping around to offset 0 */
-- 
2.56.1



