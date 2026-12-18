Delivery-date: Fri, 18 Dec 2026 14:27:33 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXzh-003FaJ-0Q
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:27:33 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 993D3205BD0
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:27:32 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gClUwTYV;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rFyKBLXL;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600452; a=rsa-sha256;
	cv=none;
	b=BvUgKysPImWkOEyHkKgCKnzJZ8dEkr3dAkKfpxz17bWpWUeR5Pq9sFaGi7zYdcoJtTRXUX
	Zv14HBUJWnCJWgmM4h9P+Ha8YghvrMCYYYTtZHo9ROBhe1jQTIOVPSNxF0V8xQJ76Nbqj8
	oVjSVgBlvNyVOHZzXARs8rUu0fQT36kW6krYevizLa8KHkpwwb76q6UAJ1Ez9xydOqKfZS
	q4egztkYYVyZS6mtf97AU54Uzm9J1GdHm/OKYbVHwbeFmWFMZo8S9vSYkoZr05qUrR0ym5
	8H8whMo3NMj0gBLeSucNrUXpC8EtQ2tku2jZ6FO/gvuNkCuH7EhM6hVQdw2MGA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gClUwTYV;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rFyKBLXL;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600452;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=X9b2ul2mEoYi9DNlZwS800XKRhFcWGb7cTJmVWh3ick=;
	b=Msf9Sq0DLyeokV6hu3HD5Rq1Qd1TdgYovBXJCVgP5MmlsVIMpFoxXuCQt2vweSTX2tCdkK
	xzOYibODR4Mj+rtPLUUtXV8Pln0oaMU9S/dZN2EU7fflpE5oiZ6ihqT5TTF5vfUGwukHsi
	Yj/fKchl7hCayCokatz9fEycGKculHGa+t19XbjJ/WNRs2VUVZ57io0MM+q+GYSdSRzq5e
	oc6tPi6WI2zAqnpq78XuqHjMaQdjXgsLYMqpzzjjEemhT2DATwnIkMayL1WqL0a0F/0FN3
	h3sh6+/o5PEcA2KxPrhMTI/Eiok647TfmsbFeqOouIL43K7aGYfHyKWeKoF8Ag==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X9b2ul2mEoYi9DNlZwS800XKRhFcWGb7cTJmVWh3ick=; b=gClUwTYVxyuF3n
	Pe6QaG4RBbSgAisc5I3Ua0tFxKGamAP7EjH1bt7gz1TGvcx0FsyHEDMeitLm2IyXoY7f3VU0OrYhD
	3hdN/CUs2Nng6a5WDbma9D1zCNxQftxT+Ua+IAFS32ns1tgjFAa0/V7ek3NzNV3tq6W8qw6/FQ+Cd
	BfTdJ52Rr97L9qCFjh/w/inqfd2enlcmHpqO0eHSuBDPwmfZntyB2t6JzS1xOqeLjXeLJJU1lNiDi
	If3Xvm7i9b3T6C7EN2SJ1uwQTv5P+tWsKSOrYYv6B44aRf7bGbnVXcqkk9tIa3ABZx4PEsBmaqs7P
	FcSac5BdKf7+WIlg+X7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXv8-00000002ZGX-0wxq;
	Fri, 18 Dec 2026 13:22:50 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXv3-00000002ZBi-2iA1
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:46 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so2096676a12.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600164; x=1798204964; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9b2ul2mEoYi9DNlZwS800XKRhFcWGb7cTJmVWh3ick=;
        b=rFyKBLXLDhK30sPOeGB4zJXcArI0KuOQMov+kNjYgBrPNBkhRuL6tW8lGzyEMbnZAy
         DULJFfuKVCUzrdSVy1qwHRSGOSx+LBjO6cghgFG94KqsZRq8miWUlW7yQyyrQEciQmER
         CC0NrEVcsvp1d2gBw10ddKlfat4z5r2leNJ3V6uSVwZKZ5M0WVQr1CWha+FdrwxOpRmg
         I4LM5oqmzrXFLMlVf6gFUaqXARnEXeDL2B3XAMbsn+H+JbalDJr+yVF2Q+kRqhSfmkJA
         uPg20/hELKCigy1+03TPYJvAPJcRtd9JY6AdVlhlaxDaTrQh7Ncw2xcwT1fjbVBoOsbU
         6G5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600164; x=1798204964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X9b2ul2mEoYi9DNlZwS800XKRhFcWGb7cTJmVWh3ick=;
        b=uNZJylv98skEM7zE2kYQxOqq/BGyqoeMtlMUJ8vnynh9A4vKASuTE4lVKdUsKN5GQu
         6rMgWuHA4B8skKCrPst7kc6O+wSM0vyOIXJ2wDSy8gglgb1OGyKhNlj1pXiEj0Q9Vf2G
         ESFtPXvK5p/m7jJ7eYxGq7HN9K3iBlyYMgbXj8ZKMXFLK/4NoB3n8fWyv5HW1INAC6Nq
         HH/HGtFD6dICFFd1uUzcm86mmgoAtuivN8COMi7FFe+zLi5973r9UjJznyevTsWYypcz
         ABv2QeFc+W4cD/3a7heFi+ytivt7YuLPFXXdBE1LxMkZzsScu/tYLKQ2+2ROwiZFUxua
         Rxfg==
X-Gm-Message-State: AB4q+uFOQMNyvsjZs9atCXo96Jwl90FZqI6rh6VaskOzKMTBVRAN7Df2
	YhUtQ8aQZjAnKn5jLARzNfjSub40x3TG7GIw+8/5zimV4FGEOH3DmVWHe8+i3TnV
X-Gm-Gg: AZFdTZcKyKm8/rEkrLlkfBjzryq0m1qr6R9Q8Pi9lHvv72mWFapegYU4DcZa6GT9IiT
	2feNgEx63RwwtB2IklN3MGlDGdjct/8rlDr4NgVVM5NSVSVax4PjHfXeblEMY5m8w8qk75CG1pp
	G01dv/L8dQGS7PWUJ/h3LbNR6mjR02mixd02tCqXF+Q0ZOKtFYeO3xk7XqAcj78mbBlYkwsyBal
	9DW0a3GyCEIoBxdXyUByhRFsGCVfm1dRFrY3FJsGX7Pnv0xMf+I8YRITpdFxYA/NiWQrsbe3fHZ
	wUfN02OQbDbfCGdZ7ilizzJrdFmVC6QpIJb3Dc/Q7+jDiNt/ey55yFhi3VdRnUDLkr3+Eoqv/hB
	joTLU7aQ5W+w5LVhXH8GbtlyOjvqIz4dM5SaPOIFOHF/zektZ4AtiJjhWYE3ytjQ4a+fCWSV0jE
	2K8rxh6QI8GMBH5ouDbEYhtOBddwraeyUdh6Ps8ev92PpgV+Adjym5s1SNV3vABYXvqMRKi79/9
	P3awTYPLAEbiUO37rMLwALjvuNYI5y5AEvaZvuJuM1uTlVPUfbEGtlWr2/CttDf6tlqcJwSL0YJ
	SOaEz/HisKP520S/nZZ2LNx9S/KL4t2XXf182NT2kWT+xooj/dxBZwvzQNho8ErDqwjL6M1iIV3
	g9HDnrg1YRcQLm5o=
X-Received: by 2002:a05:6402:2750:b0:6b6:eefc:ae7a with SMTP id 4fb4d7f45d1cf-6cb31afac9amr3369780a12.4.1797600163379;
        Fri, 18 Dec 2026 05:22:43 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:42 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 13/14] powerpc: mpc85xx: wrap the address after the reset vector explicitly
Date: Fri, 18 Dec 2026 16:22:19 +0300
Message-ID: <20261218132220.1828138-14-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052245_696388_70FE1BEC 
X-CRM114-Status: GOOD (  11.43  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The script continues at RESET_VECTOR_ADDRESS + 0x4 after the
    reset vector. For the boards that place the vector at 0xfffffffc this lands
    exactly on the 4 GiB boundary, and the two linkers disagree abo [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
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
                             [2a00:1450:4864:20:0:0:0:533 listed in]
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
X-Rspamd-Queue-Id: 993D3205BD0
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::533:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: n333r14td4aaqmsm6pqqu8kfkwq17f7m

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



