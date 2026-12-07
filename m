Delivery-date: Mon, 07 Dec 2026 10:48:01 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaVKD-007FmA-2W
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 10:48:01 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3E9D12001FC
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 10:48:01 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wxxAV5o1;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D8kZCZxe;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796636881;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=cfgydDw/2C72s/DK5YaMPQRD/iIMfLBbhrNDW+haP9M=;
	b=fIDkVpRobxzQGE7nDZ/FPV7e3fhks1ml+Bi1m1qdPUUdAAlj4YA5SApE8MB0egiyVJyNPU
	AulAAxxWLG4K3VsQ9AtxEyUJqpd6DcbIdx4A8EUs/QEfB2a7CT+F3SGqhvieKMq5Lxtqgl
	N1rClhfsHy6/zOBG2/EQE7O8S1hIrxGkkuY5K4wYFowAg3zltnOTQCe1dDPwDne00/36up
	/ApiEEGOKLZEiC/xXkX1LkP+0lNCPgKHW9p9sPrDWLiDRo9AIrNenMbRnUWZ21TvZpq7W2
	XGV5wvXoZWsX7WqdfPOpilX35WWFaAe5wmnTk5NoMf3i6u4MwwJOzqC837JEtw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796636881; a=rsa-sha256;
	cv=none;
	b=IyefpIqOYXoSMeDsWEspN/ncF7lagBUY7iASZcuDu8FabdOSgiKxA/+geLXsiZtxNCSATS
	Myxp//siTnbvpMSQtMmptCR+VANiVnwHE9hszwSc5b4CWYNQVf5/v5qRRvhhBSDG7sTFGL
	3Fs+7wO4EA1okzM+890Mmuf2KoMvRWwXe6QuubtMWNN8xaGo/z0CP1fFcEGVcCdEtEDWJ+
	6n9SRBICZNPmUfYhIN98tYWio79JgPqtQxI0hvDitjZmxDzM4OuRPZp3T/XE1R04ojU4L5
	ukQx0cNAcH9wtcuM90iFOJLBf8KrWyTWVBkO2es7rY4D1y7JuIc3upc9WgPZ3A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wxxAV5o1;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D8kZCZxe;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cfgydDw/2C72s/DK5YaMPQRD/iIMfLBbhrNDW+haP9M=; b=wxxAV5o1QRlnR7
	5uen5/17TeNhsfIcAuzSE05DOZhjXE8TRmcroWbNsJjhQi0ZPDu3y7qlZZKToOP3hmP6XkE+ChgPV
	wq27Vcogf0xtAzWVICZyhDEKUE9XbmGuFDphi21CwN+MKxPNuOXpfRZulLivr47QLKNlgz/Ydjdhh
	dwrYQRWATemvFMm6bSjzJ1697P40Ay+G8VllO0bwKga6kcd4e8Fpwq6s1GJ/8qm74HXqnBIwZN+vd
	hbZrhl9WigX5YIB65l7+gY1zCWxsDOS5O6yk6zpdY6GfVPwuFUfWkdV3gBUbMGbG7t7sVtbuFgloE
	lRSgoGE6CbzD8x+VDAZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVJA-000000058qF-0Fcu;
	Mon, 07 Dec 2026 09:46:56 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVJ5-000000058mc-1j5j
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 09:46:53 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1802180f8f.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 01:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636809; x=1797241609; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cfgydDw/2C72s/DK5YaMPQRD/iIMfLBbhrNDW+haP9M=;
        b=D8kZCZxerepNE4TJaXLDHlrZCnhg54sESOV4dOazBIUmY/M03SuZi24XxVVBUyDeUk
         YSrQZlSNtTgTuOJxHHqKZ6HalwMBQmTWNIDOnD3qt7V2ghOZ3UNQFZrLOmuGLhUT8IMM
         6xbl2/qVFEHxuA46HRHV6waOn2vT/W4XX1iQcLsPB3B5YCgC2C8Hc4xLT6X64db2xtD0
         Udht0kAvBrg2jxzByd/DwTBpB19SpYQMpNza1qdHnYxkgC/Q0jlERy9srZn/7QNLGS2U
         i83rAV0N9Wxt9icaAecTrre78AyXLBwXz6d07Uy1IVsoy7w1KNHVCI+NxtY6HJd80p42
         Oqdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636809; x=1797241609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cfgydDw/2C72s/DK5YaMPQRD/iIMfLBbhrNDW+haP9M=;
        b=UAqi9uv64IvkoEyFwsSTtFGZbvqSHMC/mDUsJw3ADdZGQ3Ijt9bA9qNpBGelZ/jNin
         Vd3lh7Hrgo8hTqmQvUsj84UQzVtwihic5kJCYlFX3Z0oROfZ7xM3HoWJhD7i0h98smMv
         KI59P+uX03gA5abm9Fbv4Um8F+BdTDo80SDbRU7fvnEJLJTCAjvQHBcxCcO8MMwznHgB
         1e7rS7ajoPW7ewBLZFjYq5YLQMH1uOVQuEs0F3s7zdT9Ord6cs0JAlP7cXo7Y9jpFS55
         hXMCL91/8jjs4amyGKPTWN6oJzqrtkOzrrmQrTDKIUjgz//dn16aEHQKMj2Nm09odPu+
         Eong==
X-Gm-Message-State: APuU4Z+0OVvhECZ1Kb4hrmLCWxH1fEUcVVLRCcNesKPJPPe880kwPXgY
	7444f7TELs44i4+iGiXu2iyqTg9NZcXZAHpVlpdZDkg+Ek4Xb0OxvUhrrSiuYDkW+cY=
X-Gm-Gg: AZFdTZeWjv4iyzDIAbaDUDMdTvDHJhxEqAN5fBoiQSymkS2lJrEMI1esKUbYeF7Csuv
	3q1nkEFyNRebAeM3ZxGZS/x/+fVbn9tTcuNFF5CXsQdprikfWNYuMMCzH3UBzYzITXvyfqLnGO+
	jO5RpRJ36kzBzZ9c1MCWxISbtspfn0pxptPsRJG1e20yjxePdrJo4RjjPjGfzun6Y6dGdItSDC4
	KKoFPVsKXLxdF3LUjhsAf4m3TLmcxpUmS7UpFPProRQUfhVYsBGwWVpn5CfBeSvORr38qzxOdqA
	74QlFJXuI61pumwaKZE/7qYNfHfD7uYbb4+i3q68OXM5Ohu9tdbtoC3jff67uKRoURcySvXybtq
	zr+e5Q7lUbpS7mPBQHOnBK4ML1R2egWenLoZN4eGKis3WlxPjHo4bM5wjVQ31foGXVO0sBn/7Eb
	KEd2LxWY3U04xxXHTtpX5NSRhb4uATIMlsXVq8Ny7sLpNhNBrX3E1wQFFWrbBjyV8YWutjZjSqE
	GhyJXMnOV44SnGPGKD5jTCM6Xz3qc/Bb7AFshNbLlPWvOjvuQBAS6w4eowTIgSNepXYp+dpBY1b
	fP/Ij7S0uZEN5kRUbW6fsWRxP1VTvmFlXr2wjw8=
X-Received: by 2002:a05:600c:3b0e:b0:4bb:d92a:6db6 with SMTP id 5b1f17b1804b1-4bbeb8bd475mr188838535e9.8.1796636809502;
        Mon, 07 Dec 2026 01:46:49 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm28720899f8f.9.2026.12.07.01.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:46:48 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/2] lib: arith: free variable names left on the value stack
Date: Mon,  7 Dec 2026 12:46:40 +0300
Message-ID: <20261207094640.1467760-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207094640.1467760-1-eagle.alexander923@gmail.com>
References: <20261207094640.1467760-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014651_483760_CC1353F4 
X-CRM114-Status: GOOD (  13.26  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The var name of a slot is only freed when that slot is consumed
    as the result of an operation, so two paths leak the allocated strings: -
    In arith_apply(), the right operand of a binary operator is resolved with
    arith_lookup_val() and then popped by moving the stack pointer, but its var
    name is never released. The slot is only reused [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42a listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42a:received];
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
X-Rspamd-Queue-Id: 3E9D12001FC
X-Rspamd-Server: mx1
X-Stat-Signature: 7s5q667y6ib4tosyamcpu3r88f3bq8sx

The var name of a slot is only freed when that slot is consumed as the
result of an operation, so two paths leak the allocated strings:

  - In arith_apply(), the right operand of a binary operator is resolved
    with arith_lookup_val() and then popped by moving the stack pointer,
    but its var name is never released.  The slot is only reused, and the
    string only freed, if a later expression happens to write to it.
  - In evaluate_string(), an error path jumps to the common ret label
    with variable names still sitting on the value stack.  Only the stack
    arrays are freed there, so every name up to the current top leaks.

Free the right operand name before popping the slot, and walk the
remaining slots down from the current top at the ret label.  free() is
safe on the NULL names of plain numbers.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 lib/arith.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/arith.c b/lib/arith.c
index 7f1db4e9dd..b41b6a09f5 100644
--- a/lib/arith.c
+++ b/lib/arith.c
@@ -351,6 +351,12 @@ static const char* noinline arith_apply(arith_state_t *math_state, operator op,
 		/* Binary operators need two arguments */
 		if (top_of_stack == numstack)
 			goto err;
+		/*
+		 * Erase the var name of the right operand, it is just
+		 * a number now
+		 */
+		free(top_of_stack->var);
+		top_of_stack->var = NULL;
 		/* ...and they pop one */
 		NUMPTR = top_of_stack; /* this decrements NUMPTR */
 
@@ -751,6 +757,10 @@ next: ;
 	errmsg = "arithmetic syntax error";
 err_with_custom_msg:
 ret:
+	if (numstack) {
+		while (numstackptr != numstack)
+			free((--numstackptr)->var);
+	}
 	free(stack);
 	free(numstack);
 	math_state->errmsg = errmsg;
-- 
2.56.1



