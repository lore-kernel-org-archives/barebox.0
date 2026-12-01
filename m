Delivery-date: Tue, 01 Dec 2026 11:24:47 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYL2V-005BRn-2X
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 11:24:47 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 436232027E3
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 11:24:47 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="JF/4Es9a";
	dkim=pass header.d=gmail.com header.s=20260707 header.b="WJ/EsUFa";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796120687;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=LLMtYvqndyPTaPCL23Sc6UNoAe61Px37JOulf80+bzY=;
	b=gASUDS1Mt0G+MV45JMwzjcGfyzuHNHkp9hob5Km11bNZTBQ4yRo6J4cK0nYgzhhOO62liX
	YDn5huZpi9f+CH9MCrrjWlUOJft05juhWm1r0AAbIGf13dFZMX2FwBDDItBDG1l5sJDHcj
	/+olJ9djdBpdN3q5M5AGsur2caWKmJcJYBb8ThZEWk2zV+Pq8xf1mqdXk+cG7fr9QxFR4c
	w++1WSJE218HWBY+8LMGU7fu1w+3DsYl97H5DEEa3Z4OCWeHlfH0M0+VMu0Mf7UX58XsRX
	ddaogmQJVYdH39atVoJtwGTFY66p/DeQCDe0Nnfq10OaTV2Sr+5wG0/KZlOSmA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="JF/4Es9a";
	dkim=pass header.d=gmail.com header.s=20260707 header.b="WJ/EsUFa";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796120687; a=rsa-sha256;
	cv=none;
	b=OpOjAjlZNQryMAEfpTQnH1yQSH8TgN8v6dfBafUyGoZzKEg0rjSidqLxQ5VG+2SAeb0VNb
	e0PnhFo/ya8KpfPuuZg6ZfXlUEbkIf80BDR/72Chn0LDfV19jYGklfK3hcqV5fdYKsngSG
	D8dahZzKDyqXPpWN8c1eBXQbNQ8dlxS/XhLEOErvaqWlpVfVjIko0/Otp0lVGORZD0OXd/
	V4vJx6bPmixolUVRYigeGbDjbMa0PK75S/LL3MGhowh1DRNnHsi0k+sL+eGJOVfEmbgAbM
	gSe3e15KV5DDX2YLrXVgUCR8bS0wM9LBfTN3SFB03Htn1tPCID8JPaqnzhpOsA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LLMtYvqndyPTaPCL23Sc6UNoAe61Px37JOulf80+bzY=; b=JF/4Es9aL4fTZ4s5WfWHFCtxbI
	UiwJ06wBlFKxzb2sYzBivp+hPNbHhXoQ+BMCWfK+X9tPMtIIljH7407Xw6pcujVJXZ5+ein7ZIEkG
	p/2+1wG/W1m9a1hD8jgNv45FSQ01Vk9ZZB+SNNS1oPxs3LNe1kJlFVyTGJIHDOt9IHuASKAxYpyHg
	+4pYuUfSADHeUImZHZr1/ZT6gZINR9M8hLp2ObT2ZwhLowuvyfkpyJCh3dMUg256t/0CrSHV7Ak7c
	vTojJTIr6oLzb+Mv0wL725tgOpx6P2wdINRvFSu1TEtoO7sh7kXvnyASn2gFx5z6yfqehgvkn1pHQ
	Cy4rceIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJqJ-000000078mb-19nW;
	Tue, 01 Dec 2026 09:08:07 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJqB-000000078hd-3gGn
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 09:08:03 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so118292835e9.2
        for <barebox@lists.infradead.org>; Tue, 01 Dec 2026 01:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116078; x=1796720878; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLMtYvqndyPTaPCL23Sc6UNoAe61Px37JOulf80+bzY=;
        b=WJ/EsUFathLzA+59TQejCV4RvrEKFJb46cUOruv5FQBF8cbsXq413OjvZQCGBPWLCP
         0U3JrOYm69itovhrtDoq6C4bn40LV6ycgM5lDGOK9rV5h9nWTBBlzh2Tu2LewyTLHSCP
         slHqL0+BC20ktG8VtQVmHNPedzrYQI5OnOQnndteUShhYH7fRjLgNJdWQoip3curK7Rs
         MLrI4JY8cjfRfLW5twptyhKIvp4PWl/mDcHtvPtExpakJ/P2ovTKwPQVCrV1qKMwq5Lv
         +hloiRAJd7RJkxbUqunvC9eFyqnqrsqJYJHkchS9gguUNmzUr6HkInms+5Iqr5rWSuL3
         bD+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116078; x=1796720878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLMtYvqndyPTaPCL23Sc6UNoAe61Px37JOulf80+bzY=;
        b=KAESc/XOn4nS7HhTVablyj+7Zdhq2SbQlMXER5TGMjNuDjnCWCW/lShmHH0rZ9pYbV
         b9NeArhwiuGCDYcmxo4pDeM8Ih/M/Hal0xuuF8Ufbx7IovArQJQW2EDMFk5npjJK/WZ/
         PyIdPMbJU/qTF8rxY52DjE805z8tj0rUreiKfbE0oz6cVSmEjxxg4MTWzHtvdwN+YCEl
         4h3WVsPIP0YQeB+x3LtoZHXQDKDiSfMCUS3Lklu6oGn0fYns2hufIKIJG15iDojWV0ZL
         1wj2e3NYWZ7W9PbnjJxzLaTVqt7YmWlJTN3HMAFxiV0TDbT87MqjrogcRcWuqgEqlTgz
         IHjA==
X-Gm-Message-State: APuU4Z8MTvmGEkquSRVZ+h02+QWedJ4n4L1xklTAiDGgubJ6z3f4B4+Z
	/78klqnUuAieniEIeSov/9giiE+ljakEbt889VpHZPa8urP7WW1DjB2caArb6B47eA0=
X-Gm-Gg: AZFdTZfrCKmEpKkGsq8AQJXhKXcAPDHI6Psw6USMzZqXx0cKxqn0LmzHPY+Zw5/P9ZG
	xksyu3vEjo99ltRGzftI9S+u9l6hJd7mVKHjEaRt3ncMQi64WBnx4xbobYz/LwuuuNCml6KHsFn
	3KB9B6kd9Kpo3E+oiQm/DJeOjOFTa+G1OkMgDA2zTKJ85bEXzhxATlgRHSJprUdsVVO/vIr9F5g
	i+CniNHI8/4bQYMXSbe9yvpcvkzSpPuPh13JV+gNf42umw2XdscONGML0/aBSOUAdYTwRb/TrT+
	FYzVBIdm0qvNhOmlNz0rlH7+Vy0UvGkvu5dhQVP8CNA3QNIqWX+q58/z1AAPamg5YYm43ihDu/z
	6rlWdUcQPUV1JUUM0zD+t8UNDSIjIKHhaizlpBSRZwH0uhvKCP+4BZ6sI/wgZFo+lW8YTgBd3Pm
	pe1DGD5gWdfyaZNBn5Qtw7HST5x7aZ+5foK7FdV4YS3Ww8YB0pANeWAzUY75DPgIiwxe0WGY79Y
	Fmd+nFbi+ZK5MXkvgqXANwdEwg4y+lbWCPgr3h9ZnbFQ6mfrlmv4x7Y+u5EKU+bqj/fs+RFlgTO
	WLBuVHqREnbb1wet3C6bhzQUgaNUuIAHMtcp5lo=
X-Received: by 2002:a05:600c:3b84:b0:4bb:6f45:2a6d with SMTP id 5b1f17b1804b1-4bb888074bbmr858541375e9.12.1796116077631;
        Tue, 01 Dec 2026 01:07:57 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1010512775e9.8.2026.12.01.01.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:56 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] crypto: caam: don't build blobgen helper without the CAAM driver
Date: Tue,  1 Dec 2026 12:07:37 +0300
Message-ID: <20261201090737.124059-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_010802_120428_C6ACB6BB 
X-CRM114-Status: GOOD (  15.57  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  caam-blobgen.o is an integral part of the CAAM driver: it
   calls into caam_jr_enqueue() and uses the caam_little_end, caam_imx and caam_ptr_sz
    globals, all of which are provided by ctrl.o/jr.o. It was [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:335 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Stat-Signature: 83dd8d51wormddxjubummhgydiubiiq3
X-Spamd-Result: default: False [-7.41 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::335:received];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TAGGED_RCPT(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 436232027E3

caam-blobgen.o is an integral part of the CAAM driver: it calls into
caam_jr_enqueue() and uses the caam_little_end, caam_imx and caam_ptr_sz
globals, all of which are provided by ctrl.o/jr.o. It was nevertheless
built whenever the generic CONFIG_BLOBGEN core was enabled, so a
COMPILE_TEST configuration with BLOBGEN=y and CRYPTO_DEV_FSL_CAAM=n
failed to link:

  ld: caam-blobgen.c:(.text+0x4ea): undefined reference to
  `caam_little_end'
  ld: caam-blobgen.c:(.text+0xdde): undefined reference to `caam_imx'
  ld: caam-blobgen.c:(.text+0x7e4): undefined reference to `caam_ptr_sz'

The reverse combination is fine, so introduce a hidden symbol expressing
the conjunction of both and use it for the Makefile entry and for the
call site in caam_probe(), which previously compiled a call to a
non-existent caam_blob_gen_probe() in the same configuration.

Fixes: 1e951027d89c ("crypto: caam: add blobgen driver")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/crypto/caam/Kconfig  | 9 +++++++++
 drivers/crypto/caam/Makefile | 2 +-
 drivers/crypto/caam/ctrl.c   | 2 +-
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/caam/Kconfig b/drivers/crypto/caam/Kconfig
index e7f57708f3..137e6e908a 100644
--- a/drivers/crypto/caam/Kconfig
+++ b/drivers/crypto/caam/Kconfig
@@ -38,3 +38,12 @@ config CRYPTO_DEV_FSL_CAAM_RNG
 config FSL_CAAM_RNG_PBL_INIT
 	bool "Setup CAAM in EL3"
 	depends on ARCH_IMX8M
+
+config CRYPTO_DEV_FSL_CAAM_BLOB_GEN
+	def_bool BLOBGEN
+	depends on CRYPTO_DEV_FSL_CAAM
+	help
+	  The CAAM blob generator is an integral part of the CAAM driver
+	  and needs the blobgen core, but it must not be built when the
+	  CAAM driver itself is disabled, as it references CAAM internals.
+	  This hidden symbol expresses the conjunction of both.
diff --git a/drivers/crypto/caam/Makefile b/drivers/crypto/caam/Makefile
index 5ab7892d95..1427cfbdcc 100644
--- a/drivers/crypto/caam/Makefile
+++ b/drivers/crypto/caam/Makefile
@@ -5,5 +5,5 @@
 obj-$(CONFIG_CRYPTO_DEV_FSL_CAAM) += ctrl.o error.o jr.o
 obj-$(CONFIG_CRYPTO_DEV_FSL_CAAM_RNG) += caamrng.o
 obj-$(CONFIG_CRYPTO_DEV_FSL_CAAM) += rng_self_test.o
-obj-$(CONFIG_BLOBGEN) += caam-blobgen.o
+obj-$(CONFIG_CRYPTO_DEV_FSL_CAAM_BLOB_GEN) += caam-blobgen.o
 pbl-$(CONFIG_FSL_CAAM_RNG_PBL_INIT) += pbl-init.o
diff --git a/drivers/crypto/caam/ctrl.c b/drivers/crypto/caam/ctrl.c
index 24a01ca094..73529ec33d 100644
--- a/drivers/crypto/caam/ctrl.c
+++ b/drivers/crypto/caam/ctrl.c
@@ -665,7 +665,7 @@ static int caam_probe(struct device *dev)
 		}
 	}
 
-	if (IS_ENABLED(CONFIG_BLOBGEN)) {
+	if (IS_ENABLED(CONFIG_CRYPTO_DEV_FSL_CAAM_BLOB_GEN)) {
 		ret = caam_blob_gen_probe(dev, ctrlpriv->jrpdev[0]);
 		if (ret) {
 			dev_err(dev, "failed to instantiate blobgen device");
-- 
2.54.0



